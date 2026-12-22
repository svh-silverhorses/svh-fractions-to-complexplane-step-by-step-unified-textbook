# Chapter 1 — Fractions, Direct Proportionality, and the Argand Circle on $\Phi$

*From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale $12:72$ Clock, the Limit Derivative with Tangent Lines, Newsvendor Critical Fractiles, and the Bridge to $\Phi$*

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Edition:** GitHub Beginning Chapter — Direct Proportionality Foundation (December 2026)  
> **Exact Basis:** *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*  
> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH prose, derivations, worked examples, and reproducible SVG figures; primary historical sources credited in Section 1.8.

---

## Chapter Overview

Nearly every algebra student encounters a rational fraction such as

$$
R(x) = \frac{x^2 - 9}{x^2 - x - 6}
$$

early in high school, factors numerator and denominator, crosses out the common term $(x - 3)$, writes down the reduced quotient, and turns the page.

Yet that single cancellation conceals one of the deepest unifications in mathematics. The moment you stop treating a fraction as a static arithmetic problem and instead read it as a **directly proportional geometric map acting on circles in the extended complex plane $\Phi = \mathbb{C} \cup \{\infty\}$** — where every complex number is viewed geometrically as a **fractal vector or the endpoint of a rotation vector anchored at the origin** — every major layer of mathematics clicks into a single mechanism:

1. **High-school factoring** exposes both a measurable **removable hole** and an uncancelable **vertical pole**.
2. **Direct proportionality ($n_{\text{inner}} = 6 \cdot h_{\text{outer}}$)** locks the reduced fraction onto a 48-tick $12:72$ dual-scale Argand circle where every spoke displays $(x,\; f(x),\; f'(x))$ simultaneously.
3. **The Calculus 1 limit derivative** resolves a second $0/0$ obstacle by the exact same algebraic maneuver, producing both the **Cartesian tangent line** $y = 1.5 - 0.25x$ at $(0, 1.5)$ and the exact quarter-tick modulus $\lvert f'(0) \rvert = 0.25$ around the wheel.
4. **Any rational fraction** — including the **Newsvendor critical fractile** $\phi(x) = \frac{c_u}{c_u + c_o} = \frac{x}{x + 1}$ that generates normal fractile $z$-scores ("fractal $z$'s") in operations research — creates directly proportional Argand circles via Apollonius's Ratio Theorem, pole-to-asymptote inversion, and universal $1:k$ scaling conjugacy.
5. **Breaking cancellation or composing wheel symmetries** carries that single graduated circle straight across the fractal threshold into degree-2 rational Julia webs and 6-fold self-similar circle constellations ($D = \frac{\ln 7}{\ln 3} \approx 1.7712$).

---

### Quick Reading Key

| Symbol | Spoken Name | Plain-English Meaning |
| :--- | :--- | :--- |
| $\mathbb{C} \; / \; \Phi$ | "complex plane" / "extended complex plane (capital Phi)" | 2D rotation-vector endpoints $z = a + bi$, extended with $\infty$ to form $\Phi = \mathbb{C} \cup \{\infty\}$ |
| $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ | "unreduced rational fraction $R$ of $x$" | Degree-2 quotient containing a hidden removable hole at $x = 3$ and a pole at $x = -2$ |
| $f(z) = \frac{z + 3}{z + 2} = 1 + \frac{1}{z + 2}$ | "Möbius map $f$ of $z$" | Circle-preserving rational transformation on $\Phi$ with pole $-2$ and asymptote $1$ |
| $\phi(x) = \frac{x}{x + 1} = 1 - \frac{1}{x + 1}$ | "Newsvendor critical fractile $\phi$ of $x$" | Optimal service-level fraction for cost ratio $x = c_u / c_o$, feeding fractile $z^* = \Phi_{\text{norm}}^{-1}(\phi(x))$ |
| $\Delta,\; h$ | "incremental step (delta / $h$)" | Finite step added to a wheel tick or function input before taking the limit $h \to 0$ |
| $f'(x) = \lim_{h \to 0} \frac{f(x + h) - f(x)}{h}$ | "limit definition of the derivative" | Exact instantaneous tangent slope obtained by canceling $h$ and letting $h \to 0$ |
| $\lvert f'(z) \rvert$ | "local circle-scaling factor" | Factor by which $f$ shrinks ($\lt 1$), preserves ($= 1$), or stretches ($\gt 1$) tiny circles near $z$ |
| $z_+,\; z_-$ | "attracting and repelling fixed points" | Solutions of $f(z) = z$ where iterated orbits $z_{n+1} = f(z_n)$ settle in or escape |

---

## 1.1 Fractions First: Factoring, Auxiliary Quadratic Checks, the Hole, and the Pole

Every lesson in direct proportionality begins with a fraction, because a fraction is literally a comparison of two quantities measured against each other. Start with the degree-2 rational expression:

$$
R(x) = \frac{x^2 - 9}{x^2 - x - 6}.
$$

The numerator $x^2 - 9$ is a difference of two squares, splitting into $(x - 3)(x + 3)$. The denominator $x^2 - x - 6$ splits by Vieta's sum-and-product rule — two integers adding to $-1$ and multiplying to $-6$, namely $-3$ and $+2$:

$$
R(x) = \frac{(x - 3)(x + 3)}{(x - 3)(x + 2)}.
$$

### The Four-Step Intuition Behind the Auxiliary Quadratic Checks

Before canceling anything, examine the two companion quadratic factorizations paired with this fraction in the SVH Dual-Scale Notebook:

$$
y_1(x) = x^2 - 5x - 14 = (x - 7)(x + 2), \qquad y_2(x) = x^2 - x - 6 = (x - 3)(x + 2).
$$

Far from casual scratch work, running these two quadratics side by side performs four exact structural checks:

1. **Catching the Common-Factor Slip:** Pulling $x$ reflexively out of $x^2 - x - 6$ yields the broken expression $x(x - 1 - 6) = x^2 - 7x$, dropping the constant $-6$. Rewriting in standard quadratic form $ax^2 + bx + c$ resets Vieta's compass: two roots must satisfy sum $-b$ and product $c$.
2. **Opposite-Sign Gap Intuition:** Because $c \lt 0$ in both quadratics ($-14$ and $-6$), the two integers in each factorization carry opposite signs. Because $b \lt 0$ ($-5$ and $-1$), the negative number has the larger magnitude, so $\lvert b \rvert$ measures the exact gap between the two magnitudes while $\lvert c \rvert$ locks their product.
3. **One Shared Pole-Anchor Family:** Both polynomials belong to the exact linear family $(x - r)(x + 2) = x^2 - (r - 2)x - 2r$. Checking $r = 7$ first (wide gap $7 - 2 = 5$, product $7 \times 2 = 14$) calibrates the opposite-sign pattern before locking the tighter gap $r = 3$ ($3 - 2 = 1$, product $3 \times 2 = 6$) on the denominator.
4. **Hidden Euclidean GCD Lock:** Subtracting the two quadratics eliminates $x^2$ cleanly:

$$
y_2(x) - y_1(x) = (x^2 - x - 6) - (x^2 - 5x - 14) = 4x + 8 = 4(x + 2).
$$

That single subtraction certifies $\gcd(x^2 - x - 6,\; x^2 - 5x - 14) = (x + 2)$, locking down the uncancelable **pole $x = -2$** before a single graph is drawn.

### The Geometric Pivot: Splitting the Quotient

Now cancel the matching factor $(x - 3)$ for all $x \neq 3$, and divide $(x + 3)$ by $(x + 2)$:

$$
f(x) = \frac{x + 3}{x + 2} = \frac{(x + 2) + 1}{x + 2} = 1 + \frac{1}{x + 2} \qquad (x \neq 3,\; x \neq -2).
$$

> **Structural Pivot:** Writing $\frac{x + 3}{x + 2}$ as $1 + \frac{1}{x + 2}$ converts a ratio of two moving quantities into pure geometry: **every output is $1$ plus the exact reciprocal of the signed distance from the pole at $x = -2$.**

Immediately, two completely different singularities stand in plain sight:

- **Removable Hole at $(3,\; 1.2)$:** Plugging $x = 3$ into $R(x)$ gives $\frac{0}{0}$, a pinpoint gap in the domain. Yet approaching $x = 3$ from either side converges smoothly to the exact finite height
  $$
  \lim_{x \to 3} R(x) = \frac{3 + 3}{3 + 2} = \frac{6}{5} = 1.2.
  $$
- **Vertical Pole at $x = -2$:** The surviving denominator $(x + 2)$ cannot be canceled. As $x \to -2^+$, $f(x) \to +\infty$; as $x \to -2^-$, $f(x) \to -\infty$. On the extended plane $\Phi = \mathbb{C} \cup \{\infty\}$, both ends meet cleanly at the single point $f(-2) = \infty$.

![Figure 1.1: Auxiliary quadratic checks locking the shared pole x = -2 alongside the Cartesian output curve f(x) = 1 + 1/(x + 2) with exact tangent line at (0, 1.5)](../figures/fig_01_fractions_quadratics_and_cartesian_tangent.svg)

*Figure 1.1 pairs both foundations in one sightline: Left — the two auxiliary parabolas $y_1 = (x - 7)(x + 2)$ and $y_2 = (x - 3)(x + 2)$ intersect their Euclidean GCD line $4(x + 2)$ at the exact shared pole $x = -2$; Right — the Cartesian hyperbola $y = 1 + \frac{1}{x+2}$ displays the pole $x = -2$, horizontal asymptote $y = 1$, removable hole $(3, 1.2)$, fixed points along $y = x$, and the amber secant ($h = 1$) rotating into the crimson tangent line $y = 1.5 - 0.25x$ at $(0, 1.5)$.*

---

## 1.2 Direct Proportionality on the $12:72$ Dual-Scale Argand Circle

What is **direct proportionality** in its cleanest algebraic and geometric form? Two varying quantities $A$ and $B$ are directly proportional whenever their fraction stays locked to a single nonzero constant $k$:

$$
B = k \cdot A \iff \frac{A}{B} = \frac{1}{k} \qquad (k \gt 0).
$$

On a straight line, $B = kA$ is merely a ray through the origin. On a **circle**, direct proportionality becomes a **synchronized dual-scale dial** in which two concentric circumferences turn in lockstep at the exact ratio $1 : k$.

In the SVH Dual-Scale Clock, an **outer 12-hour scale** ($h_{\text{outer}} \in \{12, 1.5, 3, 4.5, 6, 7.5, 9, 10.5\}$) is locked in exact **$6:1$ direct proportionality** to an **inner 72-unit ring** ($n_{\text{inner}} \in \{72/0, 9, 18, 27, 36, 45, 54, 63\}$):

$$
n_{\text{inner}} = 6 \cdot h_{\text{outer}} \iff \frac{h_{\text{outer}}}{n_{\text{inner}}} = \frac{1}{6}.
$$

Every single outer hour pairs with its inner partner as an exact equivalent fraction of $\frac{1}{6}$:

$$
\frac{1}{6} = \frac{2}{12} = \frac{3}{18} = \frac{4}{24} = \frac{5}{30} = \frac{6}{36} = \frac{7}{42} = \frac{8}{48} = \frac{9}{54} = \frac{10}{60} = \frac{11}{66} = \frac{12}{72}.
$$

### Exact Angular Partition of the 48-Tick Wheel

Because one full rotation spans $360^\circ$, the $6:1$ direct-proportionality lock subdivides the Argand circle into four crisp angular gears:

| Angular Step | Outer Scale Increment ($\Delta h$) | Inner Scale Increment ($\Delta n = 6\Delta h$) | Ticks per Full Turn | Geometric Role on the Wheel |
| :---: | :---: | :---: | :---: | :--- |
| **$5.0^\circ$** | $\frac{1}{6} \approx 0.1667$ | $1$ inner unit | $72$ | Atomic inner-ring graduation ($360^\circ / 72$) |
| **$7.5^\circ$** | **$0.25$ ($\frac{1}{4}$)** | **$1.5$ ($\frac{3}{2}$)** | **$48$** | **Quarter-hour fine grid — matches $\lvert f'(0) \rvert = 0.25$** |
| **$30.0^\circ$** | $1$ outer hour | $6$ inner units | $12$ | Primary 12-hour spokes ($1/6$ through $12/72$) |
| **$45.0^\circ$** | **$1.5$ ($\frac{3}{2}$)** | **$9$** | **$8$** | **Major octant — exact crimson $1.5 / 9$ vector for $f(0) = 1.5$** |

### Laying Out the Fraction on the Argand Circle: $(x,\; f(x),\; f'(x))$ Together

Now wrap the reduced fraction $f(x) = 1 + \frac{1}{x + 2}$ onto the $12:72$ wheel by assigning every finite output $f(x)$ its clockwise wheel angle $\alpha(x) = 30^\circ \cdot f(x)$ (equivalent to rotation-vector endpoint $V(x) = R \cdot e^{i(\frac{\pi}{2} - \frac{\pi}{6} f(x))}$ anchored at the origin). As we prove in Section 1.3, the exact derivative is $f'(x) = -\frac{1}{(x + 2)^2}$.

Putting **all three quantities** — input $x$, dual-scale output $f(x) \; / \; 6f(x)$, and instantaneous derivative $f'(x)$ — onto the exact same spoke reveals how completely the wheel encodes the entire calculus of the fraction:

| Input $x$ | Exact Output $f(x)$ | Inner Partner $6\cdot f(x)$ | Clock Angle $\alpha = 30^\circ f(x)$ | Exact Derivative $f'(x) = -\frac{1}{(x+2)^2}$ | Scaling Factor $\lvert f'(x) \rvert$ | Landmark & Derivative Zone on the Argand Circle |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **$-3$** | **$0$** | $0$ | $0^\circ$ ($12/72$) | $-1.0000$ | $1.0000$ | Top zero anchor; **Zone 2 Isometric Ring** |
| **$x \to \infty$** | **$1$** | $6$ | $30^\circ$ ($1/6$) | $0$ | $0$ | Horizontal asymptote; total compression |
| **$3$ *(hole)*** | **$1.2$** | $7.2$ | $36^\circ$ | $-0.0400$ | $0.0400$ | Removable hole height right beside $1.25$ tick; **Zone 1** |
| **$2$** | **$1.25$** | $7.5$ | $37.5^\circ$ | $-0.0625$ | $0.0625$ | Exact $1.25$ quarter-tick ($\frac{5}{4}$); **Zone 1** |
| **$z_+ \approx 1.3028$** | **$1.3028$** | $7.82$ | $39.1^\circ$ | $-0.0917$ | $0.0917$ | Attracting fixed point ($11\times$ contraction); **Zone 1** |
| **$0$** | **$1.5$** | **$9$** | **$45^\circ$ ($1.5/9$)** | **$-0.2500$** | **$0.2500$** | **Flagship crimson radius vector ($1.5/9$); exact quarter-tick slope** |
| **$-1$** | **$2$** | $12$ | $60^\circ$ ($2/12$) | $-1.0000$ | $1.0000$ | Exact $2/12$ blue spoke; **Zone 2 Isometric Ring** |
| **$-1.5$** | **$3$** | $18$ | $90^\circ$ ($3/18$) | $-4.0000$ | $4.0000$ | East axis; **Zone 3 Pole Blow-Up ($4\times$ stretch)** |
| **$-1.8$** | **$6$** | $36$ | $180^\circ$ ($6/36$) | $-25.0000$ | $25.0000$ | South $6/36$ lock; **Zone 3 ($25\times$ stretch)** |
| **$-2$ *(pole)*** | **$\infty$** | $\infty$ | Pole on $\Phi$ | $-\infty$ | $\infty$ | Vertical pole — maps to $\infty \in \Phi$ |

Look closely at the **crimson $1.5 / 9$ vector at $45^\circ$** ($x = 0$):
- Its outer length reads $f(0) = \frac{3}{2} = 1.5$.
- Its inner proportional partner reads $6 \times 1.5 = 9$, echoing the constant $9$ in the original numerator $x^2 - 9$.
- Its derivative magnitude reads $\lvert f'(0) \rvert = 0.25$, matching the **exact $0.25$ quarter-hour tick spacing** carved all the way around the circumference.
- Meanwhile, the south anchor $6/36$ mirrors both the denominator constant $-6$ and the $6:1$ wheel multiplier.

![Figure 1.2: The 48-tick 12:72 directly proportional Argand circle laying out x, f(x), 6f(x), and f'(x) together across all three derivative zones](../figures/fig_02_dual_scale_argand_circle_x_fx_fprime.svg)

*Figure 1.2 displays the complete 48-tick $12:72$ directly proportional Argand circle with every landmark spoke carrying its exact triple $(x,\; f(x),\; f'(x))$, the flagship $45^\circ$ crimson $1.5/9$ radius vector, the Page 2 inward contraction spiral, and the three derivative regimes separating compression ($\lvert x + 2 \rvert \gt 1$), isometry ($\lvert x + 2 \rvert = 1$), and pole expansion ($\lvert x + 2 \rvert \lt 1$).*

---

## 1.3 Incremental Steps ($\Delta$), the Limit Derivative, and Exact Tangent Lines

Walking tick-by-tick around the $12:72$ wheel advances the dial additively ($H = h + \Delta h$) and multiplicatively ($H = r(1 + \Delta)$) in quarter-hour increments $\Delta h = 0.25$. Applying that exact incremental lens to $f(x) = 1 + \frac{1}{x + 2}$ shows how the output responds to any finite step $\Delta x$:

$$
\Delta f = f(x + \Delta x) - f(x) = \left(1 + \frac{1}{x + \Delta x + 2}\right) - \left(1 + \frac{1}{x + 2}\right) = \frac{(x + 2) - (x + \Delta x + 2)}{(x + 2)(x + \Delta x + 2)} = \frac{-\Delta x}{(x + 2)(x + \Delta x + 2)}.
$$

Because the denominator grows quadratically with distance from the pole $x = -2$, equal forward steps generate progressively smaller drops. Stepping across $x = 0, 1, 2, 3, 6, 12$ compresses the output cleanly along

$$
1.5000 \longrightarrow 1.3333 \longrightarrow 1.2500 \longrightarrow 1.2000 \longrightarrow 1.1250 \longrightarrow 1.0714 \longrightarrow 1,
$$

squeezing the remaining gap $\delta(x) = f(x) - 1 = \frac{1}{x + 2}$ monotonically toward zero without ever crossing $y = 1$.

### Clearing the Second $0/0$ Hole: The Five-Step Limit Derivation

Replacing $\Delta x$ with the standard Calculus 1 step letter $h$ defines the instantaneous rate of change — the **slope of the tangent line** — by the limit definition of the derivative:

$$
f'(x) = \lim_{h \to 0} \frac{f(x + h) - f(x)}{h}.
$$

Substituting $h = 0$ directly produces $\frac{0}{0}$ — the **exact same removable-hole obstacle** resolved in Section 1.1 when canceling $(x - 3)$. Watch five lines of pure algebra clear the hole:

1. **Form the difference quotient:**
   $$
   \frac{f(x + h) - f(x)}{h} = \frac{1}{h}\left(\frac{1}{x + h + 2} - \frac{1}{x + 2}\right).
   $$
2. **Combine over the common denominator:**
   $$
   = \frac{1}{h} \cdot \frac{(x + 2) - (x + h + 2)}{(x + 2)(x + h + 2)}.
   $$
3. **Simplify the numerator:**
   $$
   = \frac{-h}{h(x + 2)(x + h + 2)}.
   $$
4. **Cancel the hole factor $h$ ($h \neq 0$):**
   $$
   = \frac{-1}{(x + 2)(x + h + 2)}.
   $$
5. **Pass to the limit $h \to 0$:**
   $$
   f'(x) = \lim_{h \to 0} \frac{-1}{(x + 2)(x + h + 2)} = -\frac{1}{(x + 2)^2} \qquad (x \neq -2).
   $$

### Secant-to-Tangent Convergence at $x = 0$

Watch the secant chord anchored at $(0,\; 1.5)$ tighten step-by-step onto the crimson tangent line shown in Figure 1.1 (Right):

| Step Size $h$ | Endpoint $f(0 + h)$ | Exact Drop $\Delta f = f(h) - 1.5$ | Secant Slope $\frac{f(h) - f(0)}{h}$ | Geometric Picture on Figure 1.1 (Right) |
| :---: | :---: | :---: | :---: | :--- |
| $1.00$ | $1.33333$ | $-0.16667$ | $-0.16667$ | **Amber dashed secant** connecting $(0, 1.5)$ to $(1, 1.333)$ |
| $0.50$ | $1.40000$ | $-0.10000$ | $-0.20000$ | Chord pivots steeper downward |
| $0.25$ | $1.44444$ | $-0.05556$ | $-0.22222$ | Quarter-step secant approaches rim |
| $0.10$ | $1.47619$ | $-0.02381$ | $-0.23810$ | Nearly indistinguishable from tangent |
| $0.01$ | $1.49751$ | $-0.00249$ | $-0.24876$ | Within $0.5\%$ of exact limit |
| **$h \to 0$** | **$\longrightarrow 1.50000$** | **$\longrightarrow 0$** | **$f'(0) = -0.25000$** | **Exact crimson tangent line $T_0(x) = 1.5 - 0.25x$** |

### The Exact Tangent Line Family on the Cartesian Graph

At any base point $x_0 \neq -2$, the exact first-order tangent line to $y = f(x)$ is:

$$
T_{x_0}(x) = f(x_0) + f'(x_0)(x - x_0) = \left(1 + \frac{1}{x_0 + 2}\right) - \frac{1}{(x_0 + 2)^2}(x - x_0).
$$

Notice a remarkable direct-proportionality property of **every** tangent line to this hyperbola:

| Anchor $x_0$ | Curve Point $(x_0,\; f(x_0))$ | Exact Slope $f'(x_0)$ | Explicit Tangent Line $y = T_{x_0}(x)$ | Where $T_{x_0}$ Hits Asymptote $y = 1$ | Wheel Partner on Figure 1.2 |
| :---: | :---: | :---: | :--- | :---: | :--- |
| **$-1.5$** | $(-1.5,\; 3.00)$ | **$-4.00$** | $y = -4x - 3$ | $x = -1.0$ | $90^\circ$ ($3/18$) — $4\times$ Pole Stretch |
| **$-1$** | $(-1,\; 2.00)$ | **$-1.00$** | $y = -x + 1$ | $x = 0.0$ | $60^\circ$ ($2/12$) — Isometric Ring |
| **$0$** | **$(0,\; 1.50)$** | **$-0.25$** | **$y = 1.5 - 0.25x$** | **$x = 2.0$** *(hits $x$-axis at $x = 6$)* | **$45^\circ$ ($1.5/9$) — Flagship Red Vector** |
| **$2$** | $(2,\; 1.25)$ | **$-0.0625$** | $y = 1.375 - 0.0625x$ | $x = 6.0$ | $37.5^\circ$ ($1.25/7.5$) — Quarter-Tick |
| **$3$ *(hole)*** | $(3,\; 1.20)$ | **$-0.04$** | $y = 1.32 - 0.04x$ | $x = 8.0$ | $36^\circ$ ($1.2/7.2$) — Limiting Tangent |

Check the column **"Where $T_{x_0}$ Hits Asymptote $y = 1$"**: solving $T_{x_0}(x) = 1$ yields

$$
x_{\text{hit}} - x_0 = x_0 + 2 \iff x_{\text{hit}} = 2x_0 + 2.
$$

In plain English: **the horizontal distance from the pole $x = -2$ to the tangency point $x_0$ always equals the horizontal distance from $x_0$ to where the tangent line pierces the asymptote $y = 1$** — a clean $1:1$ direct-proportion midpoint invariant holding at every point of the hyperbola. And at $x_0 = 0$, the crimson tangent $y = 1.5 - 0.25x$ pierces the asymptote at $x = 2$ (mirroring pole distance $2$) and crosses the $x$-axis at $x = 6$ (mirroring the $6:1$ clock multiplier).

---

## 1.4 Why ANY Rational Fraction Creates the Directly Proportional Argand Circle on $\Phi$

So far we have tracked a single classroom fraction along the real number line. Now promote $x$ to a complex number $z = a + bi \in \Phi = \mathbb{C} \cup \{\infty\}$, viewing $z$ geometrically as a **fractal vector or endpoint of a rotation vector anchored at the origin**.

Take **any non-constant degree-1 rational fraction** (a Möbius transformation):

$$
f(z) = \frac{az + b}{cz + d} \qquad (c \neq 0,\quad ad - bc \neq 0).
$$

Performing one step of polynomial division puts **every** such fraction into the exact canonical form of Section 1.1:

$$
f(z) = A + \frac{K}{z - z_{\text{pole}}}, \qquad \text{where } A = \frac{a}{c},\quad z_{\text{pole}} = -\frac{d}{c},\quad K = \frac{bc - ad}{c^2} \neq 0,
$$

with exact complex derivative (by the identical five-step $h \to 0$ limit, now valid for $h \in \mathbb{C}$ approaching $0$ from **every** 2D direction):

$$
f'(z) = \frac{ad - bc}{(cz + d)^2} = -\frac{K}{(z - z_{\text{pole}})^2}.
$$

In this canonical form, **any** rational fraction decomposes into three rigid, conformal (angle-preserving) moves on $\Phi$:
1. **Shift ($z \mapsto z - z_{\text{pole}}$):** Slide the pole directly onto the origin.
2. **Inversion & Rescaling ($u \mapsto K / u$):** Turn the plane inside-out across a circle while scaling by $\lvert K \rvert$ and rotating by $\arg(K)$.
3. **Shift ($v \mapsto A + v$):** Slide $\infty$ onto the exact asymptote $A = a/c$.

Because every shift, scaling, rotation, and inversion maps generalized circles (ordinary circles or straight lines through $\infty$) to generalized circles, **three distinct, interlocking theorems prove that ANY rational fraction automatically generates directly proportional Argand circles**:

---

### Mechanism A — Apollonius's Ratio Circle Theorem (Fixed Output Magnitude $\lvert f(z) \rvert = \text{const}$)

Write $f(z) = \frac{a}{c} \cdot \frac{z - z_1}{z - z_2}$, where $z_1 = -b/a$ is the **zero** and $z_2 = -d/c$ is the **pole**. Ask a direct-proportionality question: *Which rotation-vector endpoints $z \in \mathbb{C}$ keep the distance to the zero directly proportional to the distance to the pole by a fixed ratio $k \gt 0$?*

$$
\left\lvert \frac{z - z_1}{z - z_2} \right\rvert = k \iff \lvert f(z) \rvert = k \left\lvert \frac{a}{c} \right\rvert.
$$

Square both sides using $\lvert w \rvert^2 = w\overline{w}$:

$$
(z - z_1)(\overline{z} - \overline{z_1}) = k^2 (z - z_2)(\overline{z} - \overline{z_2}).
$$

Expand and collect terms in $z\overline{z}$:

$$
(1 - k^2) z\overline{z} - (z_1 - k^2 z_2)\overline{z} - (\overline{z_1} - k^2 \overline{z_2})z = k^2 \lvert z_2 \rvert^2 - \lvert z_1 \rvert^2.
$$

- **Case $k = 1$:** The quadratic term $(1 - k^2)z\overline{z}$ vanishes identically, leaving the exact **perpendicular bisector straight line** equidistant from $z_1$ and $z_2$ (a circle passing through $\infty$ on $\Phi$).
- **Case $k \neq 1$:** Divide by $(1 - k^2)$ and complete the complex square to obtain an **exact Argand circle**:

$$
\left\lvert z - C(k) \right\rvert = \rho(k), \qquad C(k) = \frac{z_1 - k^2 z_2}{1 - k^2}, \qquad \rho(k) = \frac{k \lvert z_1 - z_2 \rvert}{\lvert 1 - k^2 \rvert}.
$$

For our flagship fraction $f(z) = \frac{z+3}{z+2}$ ($z_1 = -3,\; z_2 = -2,\; \lvert z_1 - z_2 \rvert = 1$):
- $k = 0.5$ gives center $C(0.5) = -\frac{10}{3} \approx -3.333$ and radius $\rho(0.5) = \frac{2}{3} \approx 0.667$ (shrinkage circle around zero $z_1 = -3$).
- $k = 1.0$ gives the vertical line $\operatorname{Re}(z) = -2.5$.
- $k = 2.0$ gives center $C(2.0) = -\frac{5}{3} \approx -1.667$ and radius $\rho(2.0) = \frac{2}{3} \approx 0.667$ (expansion circle around pole $z_2 = -2$).

---

### Mechanism B — Pole-Centered Circle Inversion & the Constant-Derivative $-2\theta$ Spin

Now parameterize a circle of radius $R \gt 0$ centered directly on the pole $z_{\text{pole}}$:

$$
z(\theta) = z_{\text{pole}} + R e^{i\theta} \qquad (\theta \in [0, 2\pi)).
$$

Plug $z(\theta)$ straight into $f(z) = A + \frac{K}{z - z_{\text{pole}}}$ and $f'(z) = -\frac{K}{(z - z_{\text{pole}})^2}$:

$$
w(\theta) = f(z(\theta)) = A + \frac{K}{R} e^{-i\theta}, \qquad f'(z(\theta)) = -\frac{K}{R^2} e^{-i 2\theta}.
$$

Read those two equations together — they reveal the complete **Argand Circle Trinity** for $(z,\; f(z),\; f'(z))$:

1. **Exact Output Circle:** As $z(\theta)$ sweeps a circle of radius $R$ counterclockwise ($+\theta$) around the pole, $w(\theta) = f(z(\theta))$ sweeps an **exact Argand circle of radius $\lvert K \rvert / R$ clockwise ($-\theta$)** around the asymptote $A$.
2. **Strictly Constant Derivative Magnitude:** Everywhere along that circle, the local scaling factor is locked to one constant:
   $$
   \lvert f'(z(\theta)) \rvert = \frac{\lvert K \rvert}{R^2} = \frac{\lvert w(\theta) - A \rvert^2}{\lvert K \rvert}.
   $$
3. **Double-Speed Tangent Rotation ($-2\theta$):** While the output position vector $w - A$ turns backward at angular rate $-\theta$, the derivative tangent vector $f'(z)$ spins backward at **twice that angular speed ($-2\theta$)**, tracing an inner directly proportional derivative circle of radius $\lvert K \rvert / R^2$.

> **What about higher-degree rational fractions $R(z) = P(z)/Q(z)$?**  
> By the Fundamental Theorem of Algebra and partial-fraction decomposition, any rational fraction with simple poles splits into a polynomial plus a sum of exact Möbius terms $\sum_j \frac{K_j}{z - p_j}$. Moreover, near **any** non-critical point $z_0$ where $R'(z_0) \neq 0$, Taylor's theorem gives $R(z_0 + r e^{i\theta}) = R(z_0) + R'(z_0) r e^{i\theta} + O(r^2)$: every infinitesimal circle around $z_0$ maps directly proportionally onto an infinitesimal circle around $R(z_0)$ scaled by $\lvert R'(z_0) \rvert$ and rotated by $\arg(R'(z_0))$. Degree-1 fractions are the exact global archetypes; higher-degree fractions inherit the exact same conformal circle geometry locally everywhere (and fold it globally into multi-pole fractals, as shown in Section 1.6).

---

### Mechanism C — Universal $1 : k$ Direct-Proportion Dual-Scale Conjugacy

Finally, why can **any** rational fraction wear a synchronized $1:k$ dual-scale wheel (such as the $12:72$ clock where $k = 6$)? Define the radial direct-proportion scaling map $S_k(z) = k \cdot z$ ($\zeta = kz$) and conjugate $f$:

$$
\tilde{f}_k(\zeta) = \left(S_k \circ f \circ S_k^{-1}\right)(\zeta) = k \cdot f\left(\frac{\zeta}{k}\right).
$$

Differentiating by the chain rule gives an extraordinary invariance law:

$$
\tilde{f}_k'(\zeta) = k \cdot f'\left(\frac{\zeta}{k}\right) \cdot \frac{1}{k} = f'\left(\frac{\zeta}{k}\right) \implies \tilde{f}_k'(k z) = f'(z).
$$

**Every circle radius, zero, pole, hole, and asymptote scales cleanly by the direct-proportion multiplier $k$, while the derivative $f'(z)$ — and therefore every tangent slope, contraction rate, and fractal multiplier — remains strictly invariant.**

![Figure 1.4: Three universal mechanisms proving any rational fraction generates directly proportional Argand circles on Phi](../figures/fig_04_apollonius_any_rational_fraction_circles.svg)

*Figure 1.4 illustrates all three universal mechanisms: Mechanism A (left) shows the Apollonius constant-ratio circles $\lvert z - z_1 \rvert / \lvert z - z_2 \rvert = k$ with a witness point $P$ satisfying $d_1 / d_2 = 0.5$; Mechanisms B & C (right) display pole-circle inversion $R \mapsto \lvert K \rvert / R$ with its $-2\theta$ derivative tangent vector alongside universal $1:k$ conjugacy.*

---

## 1.5 Deep Dive: Newsvendor Critical Fractiles ("Fractal $z$'s") on the Argand Circle and Tangent Graph

Now apply the exact theory of Sections 1.1–1.4 to one of the most celebrated rational fractions in economics, supply-chain engineering, and stochastic optimization: the **Newsvendor Model** (originated by Francis Ysidro Edgeworth in 1888 for bank cash reserves and formalized by Kenneth Arrow, Theodore Harris, and Jacob Marschak in 1951).

### First-Principles Derivation of the Critical Fractile

A publisher, baker, or warehouse manager must choose an order quantity $Q$ before observing random demand $D$ with cumulative distribution function $F(q) = \mathbb{P}(D \le q)$:

- **Unit Underage (Shortage) Cost $c_u \gt 0$:** Lost profit whenever demand exceeds stock ($D \gt Q$).
- **Unit Overage (Leftover) Cost $c_o \gt 0$:** Net disposal or markdown loss whenever stock exceeds demand ($D \le Q$).

Consider adding one marginal unit to $Q$. With probability $1 - F(Q)$, that unit sells and avoids an underage penalty $c_u$. With probability $F(Q)$, that unit goes unsold and incurs an overage cost $c_o$. Optimality occurs exactly when marginal expected benefit equals marginal expected cost:

$$
c_u \bigl(1 - F(Q^*)\bigr) = c_o F(Q^*) \iff c_u = (c_u + c_o) F(Q^*) \iff F^* = \frac{c_u}{c_u + c_o}.
$$

When demand follows a Normal distribution $D \sim \mathcal{N}(\mu, \sigma^2)$, converting the **critical fractile** $F^*$ into standard deviations produces the optimal **fractile $z$-score** (often called the safety-stock $z$-factor or, colloquially, the Newsvendor "fractal $z$"):

$$
z^* = \Phi_{\text{norm}}^{-1}(F^*), \qquad Q^* = \mu + \sigma z^*.
$$

*(Notation Note: Throughout SVH texts, plain $\Phi = \mathbb{C} \cup \{\infty\}$ denotes the extended complex plane, whereas subscripted $\Phi_{\text{norm}}$ denotes the standard Normal cumulative distribution function, keeping both symbols completely unambiguous.)*

### Direct-Proportion Scale Invariance & the Exact Möbius Twin Identity

Multiply **both** business costs $c_u$ and $c_o$ by any positive multiplier $k \gt 0$ — whether converting currencies, changing batch sizes, or scaling inflation:

$$
\frac{k c_u}{k c_u + k c_o} = \frac{c_u}{c_u + c_o} = F^*.
$$

Because $k$ cancels identically, the critical fractile obeys a **pure direct-proportionality law**: $F^*$ depends **only** on the single dimensionless cost ratio

$$
x = \frac{c_u}{c_o} \in [0, \infty).
$$

Divide numerator and denominator by $c_o$ to reveal the rational fraction in one variable:

$$
\phi(x) = \frac{x}{x + 1} = 1 - \frac{1}{x + 1}.
$$

Now compare $\phi(x)$ directly against our Section 1.1 high-school fraction $f(x) = \frac{x + 3}{x + 2} = 1 + \frac{1}{x + 2}$:

$$
\phi(x) = 2 - f(x - 1).
$$

> **The Exact Möbius Twin Theorem:** The Newsvendor critical fractile $\phi(x) = \frac{x}{x+1}$ is literally the **exact same hyperbola and Möbius circle map** as the classroom fraction $f(x) = \frac{x+3}{x+2}$, shifted right by $1$ unit (pole moves from $-2$ to $-1$) and reflected vertically across the horizontal asymptote $y = 1$ (coefficient $K$ flips from $+1$ to $-1$).

Compute its exact limit derivative by the identical five-step $h \to 0$ cancellation:

$$
\phi'(x) = \lim_{h \to 0} \frac{\phi(x + h) - \phi(x)}{h} = \lim_{h \to 0} \frac{1}{(x + 1)(x + h + 1)} = +\frac{1}{(x + 1)^2} \qquad (x \neq -1).
$$

Check the balanced-risk point $x = 1$ ($c_u = c_o$, 50/50 cost ratio, median $z^* = 0$):

$$
\phi(1) = \frac{1}{2} = 0.50, \qquad \phi'(1) = +\frac{1}{(1 + 1)^2} = +0.25 = \lvert f'(0) \rvert.
$$

The slope of the Newsvendor curve at $50\%$ fill rate ($+0.25$) is the **exact positive mirror** of our Section 1.3 classroom slope at the origin ($-0.25$).

### Exact Newsvendor Tangent Lines & Why $\phi'(x)$ Governs Operations Cost

At any operating cost ratio $x_0 = c_u / c_o \ge 0$, the exact tangent line to $y = \phi(x)$ is:

$$
T_{x_0}(x) = \frac{x_0}{x_0 + 1} + \frac{1}{(x_0 + 1)^2}(x - x_0).
$$

Look at how dramatically the tangent line flattens as $x_0$ rises along Figure 1.3 (Left):

- **At $x_0 = 0$:** $T_0(x) = x$, slope $\phi'(0) = +1.0000$ (maximum sensitivity — $45^\circ$ isometric line).
- **At $x_0 = 1$ ($c_u = c_o$):** $T_1(x) = 0.25x + 0.25$, slope $\phi'(1) = +0.2500$ (the bold crimson tangent line on Figure 1.3, passing cleanly through $(1, 0.50)$ and reaching the asymptote $y = 1$ at $x = 3$).
- **At $x_0 = 3$ ($c_u = 3 c_o$):** $T_3(x) = 0.0625x + 0.5625$, slope $\phi'(3) = +0.0625$ (already $4\times$ flatter than at $x = 1$).
- **At $x_0 = 19$ ($c_u = 19 c_o$):** $T_{19}(x) = 0.0025x + 0.9025$, slope $\phi'(19) = +0.0025$ — **$400\times$ flatter than at $x = 0$**.

That $1/(x + 1)^2$ decay is the exact calculus explanation for **asymptotic safety-stock explosion**: moving from a $50\%$ service level to $75\%$ requires shifting $x$ from $1$ to $3$ (a gain of $2$ ratio units), whereas moving from $95\%$ to $99\%$ requires multiplying the underage-to-overage ratio from $x = 19$ all the way to $x = 99$.

### Laying Out the Newsvendor Fractile on the Directly Proportional $12:72$ Argand Circle

Because $\phi(x) \in [0, 1]$ maps the entire half-line $[0, \infty)$ bijectively onto the unit probability interval $[0, 1]$, wrapping $\theta(x) = 360^\circ \cdot \phi(x)$ around the $12:72$ clock ($h_{\text{outer}} = 12\phi(x)$, $n_{\text{inner}} = 72\phi(x) = 6h_{\text{outer}}$) turns the entire Newsvendor table into a single directly proportional Argand wheel (Figure 1.3, Right):

| Cost Ratio $x = c_u / c_o$ | Fractile $\phi(x) = F^*$ | Normal $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ | Tangent Slope $\phi'(x) = \frac{1}{(x+1)^2}$ | Wheel Angle $\theta = 360^\circ \phi(x)$ | $12:72$ Dual Spoke ($h / n$) | Tangent Line $T_{x_0}(x)$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **$0$** | $0.000$ ($0\%$) | $-\infty$ | **$+1.0000$** | $0^\circ$ | $0 / 0$ | $y = x$ |
| **$\frac{1}{7} \approx 0.143$** | $0.125$ ($12.5\%$) | $-1.150$ | $+0.7656$ | **$45^\circ$** | **$1.5 / 9$** | $y = 0.7656x + 0.0156$ |
| **$\frac{1}{3} \approx 0.333$** | $0.250$ ($25\%$) | $-0.674$ | $+0.5625$ | **$90^\circ$** | **$3 / 18$** | $y = 0.5625x + 0.0625$ |
| **$1$ *(balanced)*** | **$0.500$ ($50\%$)** | **$0.000$** | **$+0.2500$** | **$180^\circ$** | **$6 / 36$** | **$y = 0.25x + 0.25$** |
| **$3$** | $0.750$ ($75\%$) | $+0.674$ | $+0.0625$ | **$270^\circ$** | **$9 / 54$** | $y = 0.0625x + 0.5625$ |
| **$7$** | $0.875$ ($87.5\%$) | $+1.150$ | $+0.0156$ | **$315^\circ$** | **$10.5 / 63$** | $y = 0.0156x + 0.7656$ |
| **$9$** | $0.900$ ($90\%$) | $+1.282$ | $+0.0100$ | $324^\circ$ | $10.8 / 64.8$ | $y = 0.01x + 0.81$ |
| **$19$** | $0.950$ ($95\%$) | $+1.645$ | $+0.0025$ | **$342^\circ$** | $11.4 / 68.4$ | $y = 0.0025x + 0.9025$ |
| **$x \to \infty$** | $1.000$ ($100\%$) | $+\infty$ | $0$ | $360^\circ$ | $12 / 72$ | $y = 1$ (asymptote) |

### Three Geometric Symmetries Exposed by the Circle

1. **Exact Reciprocal Mirror Symmetry:** Swapping $c_u$ and $c_o$ replaces $x$ by $1/x$, which yields
   $$
   \phi\left(\frac{1}{x}\right) = \frac{1/x}{1/x + 1} = \frac{1}{x + 1} = 1 - \phi(x), \qquad z^*\left(\frac{1}{x}\right) = -z^*(x).
   $$
   On the Argand circle, every reciprocal pair sits at **exact mirror-image angles** across the vertical $12/72$–$6/36$ diameter: $x = \frac{1}{3}$ ($90^\circ$) mirrors $x = 3$ ($270^\circ$); $x = \frac{1}{7}$ ($45^\circ$, $1.5/9$) mirrors $x = 7$ ($315^\circ$, $10.5/63$). And their tangent slopes obey an exact square-proportionality ratio:
   $$
   \frac{\phi'(1/x)}{\phi'(x)} = \frac{1 / (1/x + 1)^2}{1 / (x + 1)^2} = x^2.
   $$
2. **Exact Möbius Circle Geometry in $\Phi$:** Promoting $x \to z \in \Phi$ puts $\phi(z) = \frac{z}{z+1}$ directly under Mechanisms A, B, and C of Section 1.4: every circle $\lvert z + 1 \rvert = R$ around the pole $z = -1$ maps conformally to the exact Argand circle $\lvert w - 1 \rvert = 1/R$ around perfect fill rate $w = 1$ with constant derivative modulus $\lvert \phi'(z) \rvert = 1/R^2$, and every level set $\lvert \phi(z) \rvert = k$ is an exact Apollonius circle separating zero $z_1 = 0$ and pole $z_2 = -1$.
3. **Bridging Both "Fractile $z^*$" and "Fractal $z$":** Notice why the terminology feels so tightly linked. In operations research, $F^* = \phi(x)$ is the **critical fractile** producing the quantile $z^* = \Phi_{\text{norm}}^{-1}(F^*)$. In complex dynamics on $\Phi$, feeding the **same** Möbius rational family into repeated iteration $z_{n+1} = f(z_n)$ (and perturbing its canceled factor in Section 1.6) produces genuine **fractal $z$ trajectories** whose stability is governed by the exact same derivative modulus $\lvert f'(z) \rvert$.

![Figure 1.3: Newsvendor critical fractile function phi(x) = x/(x+1) with exact tangent lines paired with its directly proportional 12:72 Argand circle carrying Normal z* and phi'(x)](../figures/fig_03_newsvendor_function_tangent_and_argand.svg)

*Figure 1.3 pairs the Cartesian and circular views of the Newsvendor critical fractile: Left — the curve $\phi(x) = 1 - \frac{1}{x+1}$ with exact tangent lines at $x = 0$ ($\phi' = 1$), $x = 1$ ($\phi' = +0.25$, bold crimson), and $x = 3$ ($\phi' = +0.0625$, amber); Right — those exact states mapped onto the $12:72$ Argand circle with reciprocal mirror symmetry across the $12/72$–$6/36$ vertical diameter.*

### Worked Operations Example (100% Original SVH Scenario)

Suppose a small print studio sells limited-edition workbooks at a gross profit margin of **USD 18** per copy sold ($c_u = 18$) and absorbs a net overproduction markdown loss of **USD 6** per unsold copy ($c_o = 6$). Demand follows $\mathcal{N}(\mu = 400,\; \sigma = 60)$.

1. **Direct-proportion cost ratio:** $x = \frac{c_u}{c_o} = \frac{18}{6} = 3$ (unchanged if costs double to USD 36 and USD 12).
2. **Critical fractile & wheel position:** $\phi(3) = \frac{3}{3 + 1} = 0.75$, landing at $\theta = 360^\circ(0.75) = 270^\circ$ — the exact **$9 / 54$ west spoke** on the $12:72$ circle.
3. **Optimal Normal $z^*$ and print run:** $z^* = \Phi_{\text{norm}}^{-1}(0.75) \approx +0.6745$, giving $Q^* = 400 + 60(0.6745) \approx 440.5 \to 441$ copies.
4. **Tangent-line sensitivity:** $\phi'(3) = \frac{1}{(3 + 1)^2} = +0.0625$, with tangent line $T_3(x) = 0.0625x + 0.5625$. If a small cost shift nudges $x$ from $3.0$ to $3.2$ ($\Delta x = +0.2$), the tangent line predicts $\Delta \phi \approx 0.0625(0.2) = +0.0125$ ($\phi \approx 0.7625$, vs. exact $\frac{3.2}{4.2} \approx 0.7619$).

---

## 1.6 Concentric Circles on $\Phi$, Fixed Points, and the Two Routes to Complex-Plane Fractals

Return now to our flagship Möbius fraction $f(z) = \frac{z + 3}{z + 2} = 1 + \frac{1}{z + 2}$ and watch how **concentric circles centered at the origin** $\lvert z \rvert = R$ behave as $R$ expands outward across $\Phi$:

| Input Circle in $z$-Plane | Exact Geometric Image in $w$-Plane | Center & Radius (or Line Equation) | Real-Axis Diameter |
| :---: | :--- | :---: | :---: |
| **$\lvert z \rvert = 1$** *(unit circle)* | Exact circle strictly right of $w = 1$ | Center $\frac{5}{3} \approx 1.6667$, radius $\frac{1}{3} \approx 0.3333$ | $[\tfrac{4}{3},\; 2]$ |
| **$\lvert z \rvert = 2$** *(passes through pole $z = -2$)* | **Exact vertical straight line** through $f(2) = 1.25$ and $f(2i) = 1.25 - 0.25i$ | $\operatorname{Re}(w) = 1.25$ | Passes through $1.25$ and $\infty$ |
| **$\lvert z \rvert = 3$** *(hits zero $-3$ and hole $+3$)* | Exact circle touching origin $w = 0$ and hole height $1.2$ | Center $0.6000$, radius $0.6000$ | $[0,\; 1.2]$ |
| **$\lvert z \rvert = 6$** *(south clock anchor)* | Tightening circle enclosing $w = 1$ | Center $0.9375$, radius $0.1875$ | $[0.75,\; 1.125]$ |
| **$\lvert z \rvert = 12$** *(north clock anchor)* | Tight ring hugging asymptote $w = 1$ | Center $0.9857$, radius $0.0857$ | $[0.90,\; 1.0714]$ |

### Fixed-Point Contraction Under Iteration $z_{n+1} = f(z_n)$

Solving $f(z) = z$ locates the two exact fixed points where the hyperbola crosses the diagonal $y = x$ in Figure 1.1:

$$
\frac{z + 3}{z + 2} = z \iff z^2 + z - 3 = 0 \implies z_{\pm} = \frac{-1 \pm \sqrt{13}}{2}.
$$

Evaluate our exact derivative modulus $\lvert f'(z) \rvert = \frac{1}{\lvert z + 2 \rvert^2}$ at each root:

- **Repelling Fixed Point $z_- \approx -2.30278$:** $\lvert f'(z_-) \rvert = \frac{1}{(-0.30278)^2} \approx 10.908 \gt 1$, flinging nearby rotation vectors violently away from $z_-$.
- **Attracting Fixed Point $z_+ \approx +1.30278$:** $\lvert f'(z_+) \rvert = \frac{1}{(3.30278)^2} \approx 0.0917 \lt 1$, contracting nearby distances by nearly $11\times$ on every bounce. Starting from $z_0 = 0$, the alternating orbit settles directly into $z_+$:

$$
0 \longrightarrow 1.50000 \longrightarrow 1.28571 \longrightarrow 1.30435 \longrightarrow 1.30263 \longrightarrow 1.30279 \longrightarrow z_+ \approx 1.30278.
$$

### The Fractal Threshold: Two Exact Routes from One Circle to Infinite Self-Similarity

Honest mathematics draws a crisp boundary here: a **single** reduced degree-1 Möbius map $f(z) = \frac{z + 3}{z + 2}$ generates smooth, predictable flow from $z_-$ into $z_+$ — not a fractal by itself.

Yet the starting page already contains **two classical, mathematically rigorous routes** that carry our single circle across the fractal threshold on $\Phi$:

1. **Route 1 — Awakening the Unreduced Degree-2 Rational Map (Rational Julia Sets):**  
   Before canceling $(z - 3)$, $R(z) = \frac{z^2 - 9}{z^2 - z - 6}$ is a **degree-2 rational map**. Introduce any nonzero complex perturbation $\varepsilon \neq 0$ that breaks exact cancellation:
   $$
   R_\varepsilon(z) = \frac{z^2 - 9 + \varepsilon}{z^2 - z - 6}.
   $$
   Now **both** poles ($z = -2$ and $z = 3$) stay active simultaneously. Under iteration $z_{n+1} = R_\varepsilon(z_n)$, every target point owns two preimages that fold across each other endlessly at every scale. At $\varepsilon = -6.25 + 0.75i$, orbits organize around an attracting **period-7 cycle**, and coloring $\Phi$ by convergence speed reveals an intricate, self-similar **degree-2 rational Julia web**.
2. **Route 2 — Composing Conformal Circle Maps with the 6-Fold Symmetry of the $12:72$ Clock:**  
   Because Möbius maps preserve circles and angles, pairing circle scaling with the exact **6-fold rotational symmetry** encoded in the $12:72$ wheel ($n_{\text{inner}} = 6 \cdot h_{\text{outer}}$) generates a recursive 7-disk circle constellation: one central disk of radius $R/3$ surrounded by six tangent outer lobes of radius $R/3$ touching the rim cleanly at every **even hour** ($12/72,\; 2/12,\; 4/24,\; 6/36,\; 8/48,\; 10/60$) while the tangent seams align with every **odd hour** ($1/6,\; 3/18,\; 5/30,\; 7/42,\; 9/54,\; 11/66$). Repeating this 7-disk rule across radii $R,\; R/3,\; R/9,\; R/27$ yields $1 + 7 + 49 + 343 = 400$ nested circles (and $2{,}401$ fourth-generation centers) with exact **Hausdorff fractal dimension**:
   $$
   D = \frac{\ln 7}{\ln 3} \approx 1.7712.
   $$

![Figure 1.5: Exact w-plane Mobius concentric circle images on Phi alongside the 400-circle 6-fold fractal seated inside the 12:72 Argand clock](../figures/fig_05_mobius_concentric_circles_and_fractal_bridge.svg)

*Figure 1.5 unites the complex-plane finale: Left — exact $w$-plane images of $\lvert z \rvert = 1, 2, 3, 6, 12$ showing $\lvert z \rvert = 2$ unrolling into the exact vertical line $\operatorname{Re}(w) = 1.25$ and the alternating crimson/amber orbit converging to $z_+ \approx 1.303$; Right — the complete 400-circle 6-fold self-similar fractal ($D \approx 1.7712$) seated directly inside the $12:72$ fraction clock with all 12 outer/inner fractions and the crimson $1.5/9$ vector.*

---

## 1.7 From One Fraction to the SVH Research Program

Look back at what unfolded from one factored fraction and one graduated circle:

1. **Stage 0 — Complex Iteration & Boundary Funnels:** Treating an algebraic quotient as a dynamical map on $\Phi$ whose derivative modulus $\lvert f'(z) \rvert$ separates contracting basins ($\lt 1$) from repelling boundaries ($\gt 1$).
2. **Stage 1 — Eisenstein Integers ($\mathbb{Z}[\omega]$):** Inheriting the exact **6-fold hexagonal symmetry** of the $12:72$ wheel ($\omega = e^{i 2\pi / 3}$, sixth roots of unity $\pm 1, \pm \omega, \pm \omega^2$) to factor cubes $A^3 + B^3 = (A + B)(A + \omega B)(A + \omega^2 B)$ cleanly over the hexagonal lattice.
3. **Stage 2 — Modular Clock Math & CRT Sieving:** Wrapping integer arithmetic onto discrete circular clocks so impossible congruence classes vanish immediately — the exact geometric sieve philosophy behind high-throughput number-theoretic verification.

The distance between high-school algebra and complex-plane fractal geometry is far smaller than conventional curricula suggest. It begins the moment you place a directly proportional circle underneath a factored fraction, compute its tangent line, and ask where the map sends the plane.

---

## 1.8 Practice Lab & Term 1 Self-Test Quiz

### Worked Drill Set

1. **Auxiliary Pole Lock:** Given $P_1(x) = x^2 - 2x - 15$ and $P_2(x) = x^2 + x - 6$, subtract $P_2(x) - P_1(x)$ to identify their shared linear factor without factoring either polynomial first.
2. **Tangent Line Anchor Check:** For $f(x) = 1 + \frac{1}{x+2}$, compute $T_{-1}(x)$ and confirm both its slope $-1$ and the point where it crosses the asymptote $y = 1$.
3. **Apollonius Circle Construction:** Find the exact center $C(k)$ and radius $\rho(k)$ of the Apollonius circle $\left\lvert \frac{z}{z + 1} \right\rvert = \frac{1}{2}$ for the Newsvendor fractile $\phi(z) = \frac{z}{z+1}$.
4. **Newsvendor Wheel & Mirror Pair:** A specialty coffee roaster earns USD 27 profit per bag sold ($c_u = 27$) and loses USD 9 on each unsold bag ($c_o = 9$). Find $x$, $\phi(x)$, the $12:72$ wheel angle, $\phi'(x)$, and the exact mirror state when $c_u$ and $c_o$ are swapped.
5. **Concentric Unrolling:** Why does the circle $\lvert z + 1 \rvert = 1$ centered on the Newsvendor pole NOT unroll into a straight line under $\phi(z)$, whereas the origin-centered circle $\lvert z \rvert = 1$ DOES unroll into a vertical straight line? Find the exact real part of that line.

### Term 1 Diagnostic Quiz (Click to Reveal Solutions)

<details>
<summary><strong>Q1.</strong> Why does canceling (x − 3) in R(x) = (x² − 9)/(x² − x − 6) leave a removable hole instead of a pole, and what are its exact coordinates and limiting slope?</summary>

- **Answer:** Because $(x - 3)$ vanishes to the same multiplicity ($1$) in both numerator and denominator, the ratio $\frac{0}{0}$ resolves cleanly to the finite limit $\lim_{x \to 3} R(x) = \frac{3 + 3}{3 + 2} = \frac{6}{5} = 1.2$, leaving a hollow removable hole at **$(3,\; 1.2)$**. Its limiting derivative is $f'(3) = -\frac{1}{(3 + 2)^2} = -\frac{1}{25} = -0.04$.

</details>

<details>
<summary><strong>Q2.</strong> On the 12 : 72 dual-scale wheel, what are all three values (x, f(x), f'(x)) on the 45° crimson radius vector, and what is the inner partner?</summary>

- **Answer:** Input **$x = 0$**, outer output **$f(0) = 1.5$**, directly proportional inner partner **$6 \cdot f(0) = 9$** (the $1.5 / 9$ vector), and derivative **$f'(0) = -0.25$** (whose modulus $0.25$ equals the exact quarter-tick spacing around the 48-tick rim).

</details>

<details>
<summary><strong>Q3.</strong> State the exact algebraic twin identity connecting the Newsvendor critical fractile φ(x) = x/(x + 1) to f(x) = (x + 3)/(x + 2), and compare their derivatives at x = 1 and x = 0.</summary>

- **Answer:** **$\phi(x) = 2 - f(x - 1)$**. Consequently, $\phi'(x) = +\frac{1}{(x + 1)^2}$ and $f'(x) = -\frac{1}{(x + 2)^2}$, giving **$\phi'(1) = +0.25$** (at $50\%$ fill rate, $c_u = c_o$) as the exact positive mirror of **$f'(0) = -0.25$**.

</details>

<details>
<summary><strong>Q4.</strong> Under ANY degree-1 rational fraction f(z) = A + K/(z − z_pole), what happens to a pole-centered circle |z − z_pole| = R and to its derivative f'(z) as angle θ increases?</summary>

- **Answer:** The circle maps conformally onto the asymptote-centered Argand circle **$\lvert w - A \rvert = \frac{\lvert K \rvert}{R}$** moving at reversed angle **$-\theta$**, while the derivative keeps strictly constant modulus **$\lvert f'(z) \rvert = \frac{\lvert K \rvert}{R^2}$** and rotates at double reverse speed **$\arg(-K) - 2\theta$**.

</details>

<details>
<summary><strong>Q5.</strong> What is the exact Hausdorff dimension of the recursive 7-disk 6-fold circle constellation seated inside the 12 : 72 Argand clock, and which hours mark its six outer tangency lobes?</summary>

- **Answer:** Each generation replaces $1$ disk with $7$ self-similar copies scaled by factor $\frac{1}{3}$, yielding exact Hausdorff dimension **$D = \frac{\ln 7}{\ln 3} \approx 1.7712$**. Its six primary outer lobes touch the circumference cleanly at every **even hour**: $12/72,\; 2/12,\; 4/24,\; 6/36,\; 8/48,$ and $10/60$.

</details>

---

## Primary Sources & Attribution (17 U.S.C. § 102(b))

Under 17 U.S.C. § 102(b), mathematical laws, algebraic identities, limits, derivatives, Möbius transformations, Apollonius's circle theorem, and the Newsvendor critical fractile formula are uncopyrightable mathematical facts. All prose, pedagogical syntheses, dual-scale clock mappings, worked examples, and reproducible SVG figures in this chapter are 100% original works of **SVH — Silver Horses**. Primary historical literature is credited below:

| Domain | Historical Source | Core Mathematical Fact Cited |
| :--- | :--- | :--- |
| **Polynomial GCD & Ratios** | Euclid of Alexandria, *Elements*, Books V & VII (c. 300 BCE) | Direct proportionality of magnitudes and Euclidean algorithm for greatest common divisors |
| **Ratio Circles** | Apollonius of Perga, *Plane Loci* (c. 200 BCE; reconstructed via Pappus) | Locus of points with constant distance ratio $\lvert z - z_1 \rvert / \lvert z - z_2 \rvert = k$ is a circle or line |
| **Limit Derivative** | Augustin-Louis Cauchy, *Résumé des leçons sur le calcul infinitésimal* (1823) | Formal $\lim_{h \to 0} \frac{f(x+h) - f(x)}{h}$ definition of the derivative |
| **Conformal Circle Maps** | August Ferdinand Möbius, *Über eine neue Verwandtschaft zwischen ebenen Figuren* (1855) | Fractional linear transformations preserve angles and generalized circles on $\Phi$ |
| **Newsvendor Fractile** | Francis Ysidro Edgeworth, *The Mathematical Theory of Banking*, JRSS (1888); Kenneth J. Arrow, Theodore Harris & Jacob Marschak, *Optimal Inventory Policy*, *Econometrica* **19**(3) (1951) | Optimal stocking critical fractile $F^* = \frac{c_u}{c_u + c_o}$ and Normal quantile $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ |
| **Rational Julia Dynamics** | Gaston Julia (1918) & Pierre Fatou (1919), *Mémoire sur l'itération des fonctions rationnelles* | Iteration of degree $\ge 2$ rational maps on $\Phi$ generates self-similar fractal Julia sets |
| **Fractal Dimension** | Felix Hausdorff (1918); Benoit B. Mandelbrot, *The Fractal Geometry of Nature* (1982) | Scaling dimension $D = \frac{\ln N}{\ln(1/r)}$ for self-similar circle constellations |
