# Reader's Guide — How to Read the Argand Clock Constructions, Tables & 11 Categorizations

> **Purpose:** A complete, plain-English field manual for decoding every column in Chapter 2, Appendix Volumes 01–11 (`CLK-0001` through `CLK-4444`), and the master CSV dataset — plus a visual compass explaining how all 11 rational classifications organize the entire 4,444-clock atlas.

> **Quick Navigation:** [Repository Home](README.md) &nbsp;|&nbsp; [Pattern Analysis & Max Clocks Study Guide](study_guides/Pattern_Analysis_and_Maximum_Clocks_Study_Guide.md) &nbsp;|&nbsp; [Chapter 1 — Step-by-Step Constructions](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) &nbsp;|&nbsp; [Chapter 2 — 11 Classifications & 4,444-Clock Atlas](chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) &nbsp;|&nbsp; [Chapter 3 — Hypergeometric Series](chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md) &nbsp;|&nbsp; [Chapter 3 High-School Companion](study_guides/Ch03_High_School_Companion_Hypergeometric_Series_Step_by_Step.md) &nbsp;|&nbsp; [Master 4,444-Row CSV](data/SVH_4444_Rational_Argand_Clocks.csv)

![Reader's Blueprint — How to decode every column of the 4,444 Argand clock tables and all 11 rational classifications](figures/fig_00_how_to_read_argand_clock_tables.svg)

> **Figure 0.0 (Reader's Blueprint):** Every single row across the 4,444-clock atlas reads from left to right through four connected layers — **Algebra & Singularities**, **Origin Tangent Calculus**, **Dual-Scale Argand Clock Construction**, and **Critical Fractiles & Extended Plane $\Phi$**.

---

## 1. Sixty-Second Walkthrough on Two Live Rows (`CLK-0001` & `CLK-0002`)

Look at the first two rows of [Volume 01](appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md):

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock ($M:kM$) | Ticks | Spoke | $F^{\ast} / z^{\ast}$ | Line $\mathrm{Re}(w)$ | Fixed Points |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `CLK-0001` | (x² − 9) / (x² − x − 6) | 1 + 1/(x + 2) | (3, 6/5) | −2 | y = 3/2 − (1/4)x | **12:72** | 48 | `3/2 : 9` (45°) | 0.667 / +0.43 | 5/4 | 1.30, −2.30 |
| `CLK-0002` | (x² − 2x − 15) / (x² − 4x − 5) | 1 + 2/(x + 1) | (5, 4/3) | −1 | y = 3 − 2x | **12:60** | 72 | `3 : 15` (90°) | 0.333 / −0.43 | 2 | 1.73, −1.73 |

Read **`CLK-0002`** from left to right in four quick mental steps:

1. **Algebra & Singularities:** Factoring top and bottom cancels $(x - 5)$, leaving a pinpoint hollow **removable hole at `(5, 4/3)`**, a **vertical pole wall at `x = −1`**, a **horizontal asymptote floor at `A = 1`**, and a positive **residue `K = +2`** in `g(x) = 1 + 2/(x + 1)`.
2. **Origin Tangent Line:** Reading `T₀(x) = 3 − 2x` immediately tells you two calculus facts at `x = 0` without doing any algebra: the curve crosses the y-axis at height **`g(0) = 3`**, and its instantaneous tangent slope there is **`g′(0) = −2`**.
3. **Calibrated Argand Clock:** **`12:60`** means a 12-hour outer ring locked to a 60-unit inner ring (direct-proportionality multiplier **`k = 5`**, so `inner = 5 × outer`). **`72`** outer ticks divide the 360° circle into **5° steps** (`360° / 72 = 5°`, six ticks per outer hour). The flagship origin spoke **`3 : 15 (90°)`** plots outer `3` paired with inner `5 × 3 = 15` pointing straight East at **90°** clockwise from 12 o'clock, carrying an orthogonal tangent line along the boundary border.
4. **Fractiles & Extended Plane $\Phi$:** The critical fractile **`F* = 0.333`** corresponds to standard Normal quantile **`z* = −0.43`**. Lifting $g(z)$ onto the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$ (where every complex number is a rotation vector anchored at the origin), the circle $\lvert z \rvert = 1$ passes through the pole $z = -1$ and unrolls into the vertical straight line **`Re(w) = 2`**. Under iteration $z_{n+1} = g(z_n)$, orbits converge toward the real fixed point **`+1.73`** ($+\sqrt{3}$) and repel from **`−1.73`** ($-\sqrt{3}$).

---

## 2. Complete 12-Column Dictionary & Master CSV Crosswalk

Every column in the Chapter 2 showcase tables and the 11 Volume catalogs maps directly to columns in [`data/SVH_4444_Rational_Argand_Clocks.csv`](data/SVH_4444_Rational_Argand_Clocks.csv):

| Table Column | CSV Column(s) | Exact Definition & How to Read Notation |
| :--- | :--- | :--- |
| **ID** | `Clock_ID` | Unique catalog code from `CLK-0001` to `CLK-4444`. Every block of 404 IDs belongs to one classification (`C01`–`C11`). |
| **Rational Expression $R(x)$** | `Unreduced_Rational_R_x` | Single-variable rational fraction $\frac{P(x)}{Q(x)}$ before canceling the shared factor $(x - r)$. In Volumes 01–11, `x²` and true minus `−` keep all 404 rows readable at a glance. |
| **Reduced Form $g(x)$** | `Reduced_Mixed_g_x`, `Asymptote_A`, `Residue_K` | Canonical mixed-fraction form $g(x) = A + \frac{K}{x - p}$ (or flat non-nested $a/c + p_{\text{num}} / (p_{\text{den}}(cx + d))$ when $c \gt 1$). Read $A$ as the horizontal asymptote and the sign of $K$ as the quadrant orientation of the hyperbola branches. |
| **Hole $(r, y)$** | `Hole_x`, `Hole_Limit_y` | Exact coordinate $\left(r,\enspace \lim_{x \to r} R(x)\right)$ of the canceled $0/0$ puncture. Drawn as a hollow white circle on both the Cartesian graph and the Argand clock boundary border. |
| **Pole** | `Vertical_Pole` | Exact vertical asymptote $x = p = -d/c$ where $g(p) = \infty$ on $\Phi$. Drawn as a dashed crimson vertical line on Cartesian graphs. |
| **Origin Tangent $T_0(x)$** | `Origin_Tangent_T0`, `Origin_g0`, `Origin_Slope_gp0` | Exact straight line $y = g(0) + g'(0)x$ kissing the curve at $x = 0$. Fractional slopes appear in parentheses like `y = 3/2 − (1/4)x` so `(1/4)x` is never misread as `1/(4x)`. |
| **Clock ($M:kM$)** | `Clock_Scale_M_kM`, `Multiplier_k` | Direct-proportionality ring pair: outer ring has $M$ hours ($M = 12$, or $M = 24$ when $\lvert g(0) \rvert \ge 12$), and inner ring has $N = kM$ units so every spoke satisfies $n_{\text{inner}} = k \cdot h_{\text{outer}}$. |
| **Ticks** | `Outer_Ticks_T`, `Deg_Per_Tick` | Total fine ticks carved around the outer boundary border, chosen via least common denominator of landmark outputs. Angular spacing between adjacent ticks is $\Delta\theta = 360^\circ / T$. |
| **Spoke** | `Origin_Spoke`, `Origin_Angle_Deg` | Flagship origin vector written `h : n` (θ°) where $h = g(0)$ (outer ring), $n = k \cdot g(0)$ (guaranteed exact integer on the inner ring for all 4,444 clocks), and clockwise angle $\theta = (360^\circ / M) \cdot g(0) \bmod 360^\circ$. |
| **$F^{\ast} / z^{\ast}$** | `Critical_Fractile_F_Star`, `Normal_z_Star` | Critical fractile ratio $F^{\ast} \in (0, 1)$ paired with its standard Normal quantile $z^{\ast} = \Phi_{\text{norm}}^{-1}(F^{\ast})$. For Class 02 (Newsvendor), $F^{\ast} = \phi(1)$; for general clocks, $F^{\ast} = \frac{\lvert p \rvert}{\lvert p \rvert + \lvert K \rvert}$. |
| **Line $\mathrm{Re}(w)$** | `Unrolling_Line_Re_w` | On $\Phi$, the unique origin-centered circle $\lvert z \rvert = \lvert p \rvert$ touches the pole and unrolls into the exact vertical straight line $\mathrm{Re}(w) = A - \frac{K}{2p}$. |
| **Fixed Points** | `Fixed_Points` | Solutions of $g(z) = z$ ($cz^2 + (d - a)z - b = 0$): two real numbers (attractor + repeller), a complex conjugate pair `a ± bi` (elliptic rotation around circles), or `x (dbl)` (parabolic double fixed point). |

> **Extra Columns Available Only in the Master CSV:** [`SVH_4444_Rational_Argand_Clocks.csv`](data/SVH_4444_Rational_Argand_Clocks.csv) also includes exact origin concavity `Origin_Concavity_gpp0` — $g''(0)$ — Isometric Ring radius `Isometric_Radius` ($R_{\text{iso}} = \sqrt{\lvert K \rvert}$), exact `Deg_Per_Tick`, and `Notes` across all 26 columns.

---

## 3. How to Sketch Any Calibrated Argand Clock From a Table Row in 4 Steps

Given any row in Volumes 01–11, you can draw both its Cartesian tangent graph and its calibrated Argand clock by hand in under a minute:

1. **Draw the Two Rings From `Clock (M:kM)`:** Draw an outer circle marked `0` through `M` clockwise from 12 o'clock (30° per unit when `M = 12`, or 15° per unit when `M = 24`), and a concentric dashed inner circle scaled by $k = (kM)/M$ so every radial ray reads `h : k·h`.
2. **Mark the Fine Border Ticks From `Ticks`:** Divide the 360° outer boundary border into `Ticks` equal marks spaced by $\Delta\theta = 360^\circ / \text{Ticks}$ (for instance, 48 ticks = 7.5° quarter-hours, 72 ticks = 5° sixth-hours, 144 ticks = 2.5° twelfth-hours).
3. **Plot the Three Landmark Spokes:**
   - **Asymptote Spoke (Green Dashed):** Angle $\theta_A = (360^\circ / M) \cdot A \bmod 360^\circ$.
   - **Removable Hole Spoke (Hollow White Dot):** Angle $\theta_{\text{hole}} = (360^\circ / M) \cdot y_{\text{hole}} \bmod 360^\circ$.
   - **Flagship Origin Spoke (Solid Vector):** Angle given directly in the `Spoke` column, labeled `g(0) : k·g(0)`. Note that negative heights ($g(0) \lt 0$, common in Class 09) wrap **counterclockwise** from 12 o'clock (for example, `−1` on a 12-hour dial lands at `330°`, 11 o'clock).
4. **Attach the Orthogonal Bezel-Barrier Tangent:** Draw a straight tangent line through the tip of the flagship origin spoke meeting the radial vector at an exact 90° angle along the graduated outer bezel. On the paired Cartesian plot, the tangent line $T_0(x)$ lies **strictly underneath** the curve whenever $g''(0) \gt 0$ (concave up) and **strictly above** the curve whenever $g''(0) \lt 0$ (concave down).

---

## 4. How the 11 Categorizations Organize All 4,444 Clocks

Every one of the 4,444 degree-1-reducible rational expressions in this catalog reduces to canonical form $g(x) = \frac{ax + b}{cx + d} = A + \frac{K}{x - z_{\text{pole}}}$ with $c \gt 0$, $ad - bc \neq 0$, and removed factor $(x - r)$ (arbitrary higher-degree multi-pole rational expressions decompose via Euclidean division and partial fractions in Chapter 3, Section 3.4). Rather than dumping 4,444 unsorted formulas into one giant list, the atlas sorts them into **11 distinct mathematical classifications** (`404` verified clocks per class, $11 \times 404 = 4{,}444$):

### Master 11-Class Categorization Matrix

| Class & Volume | ID Range | Defining Parameters | Cartesian Shape & Concavity at $x = 0$ | Argand Clock & Plane $\Phi$ Signature |
| :---: | :---: | :--- | :--- | :--- |
| [**C01 · Vol 01**](appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md) | `0001`–`0404` | $A = 1,\enspace K \gt 0,\enspace z_p \lt 0$ | Descending hyperbola above floor $y = 1$; concave up ($g''(0) \gt 0$), tangent underneath | Includes Ch.1 flagships `12:72` (`CLK-0001`) and `12:60` (`CLK-0002`); asymptote spoke at 30° |
| [**C02 · Vol 02**](appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md) | `0405`–`0808` | $A = 1,\enspace K \lt 0,\enspace z_p \lt 0$ | Rising Newsvendor fractile $\phi(x) \in [0, 1)$; concave down ($g''(0) \lt 0$), tangent above | Directly feeds Normal safety-stock $z^{\ast} = \Phi_{\text{norm}}^{-1}(F^{\ast})$ via Gaussian $e^{-t^2/2}$ |
| [**C03 · Vol 03**](appendix_4444/Vol_03_Multi_Asymptote_Positive_Floor.md) | `0809`–`1212` | $A \in \lbrace2..7\rbrace,\enspace K \gt 0,\enspace z_p \lt 0$ | Vertically lifted positive floors; identical derivative slopes across floors | Asymptote spoke steps clockwise by 30° per integer lift in $A$ |
| [**C04 · Vol 04**](appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md) | `1213`–`1616` | $A \in \lbrace2..7\rbrace,\enspace K \lt 0,\enspace z_p \lt 0$ | Michaelis–Menten saturation ceilings rising toward finite capacity $y = A$ | Origin slope $g'(0)$ sets startup speed; $\lvert z_p \rvert$ sets half-saturation midpoint |
| [**C05 · Vol 05**](appendix_4444/Vol_05_Positive_Pole_Mirror_Concavity.md) | `1617`–`2020` | $z_p \gt 0,\enspace A \in \lbrace1..3\rbrace$ | Pole sits right of the y-axis, placing $x = 0$ on the **left** branch and flipping $g''(0)$ | Flips which side of the curve the tangent line hugs and shifts unrolling line $\mathrm{Re}(w)$ |
| [**C06 · Vol 06**](appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md) | `2021`–`2424` | $(b + ax)/(d - cx)$, positive origin slope | `[1/1]` Padé rational approximants to $e^{\lambda x}$ (for example $(2+x)/(2-x)$ matches $e^x$ through curvature $y''(0) = 1$) | Cayley maps sending the entire imaginary axis $z = it$ straight onto the unit Argand circle $\lvert w \rvert = 1$ |
| [**C07 · Vol 07**](appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md) | `2425`–`2828` | Non-monic $c \in \lbrace2..6\rbrace$, $\gcd(c, d) = 1$ | Fractional poles $z_p = -d/c$ and fractional asymptotes $A = a/c$ with $c^2$ derivative gain | High-resolution boundary borders (72, 96, 120, 144 ticks) auto-calibrated by landmark LCD |
| [**C08 · Vol 08**](appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md) | `2829`–`3232` | Proper fraction $a = 0 \implies A = 0$ | Pure inverse-proportionality $g(x) = K/(x - p)$ decaying to the x-axis | Every tangent line encloses a **constant-area triangle** ($\text{Area} = 2\lvert K \rvert$) with the asymptotes |
| [**C09 · Vol 09**](appendix_4444/Vol_09_Negative_Asymptote_Reflections.md) | `3233`–`3636` | Negative asymptote $A \lt 0,\enspace d \gt 0$ | Inverted hyperbolas settling below the x-axis | Negative origin heights wrap **counterclockwise** around the dial via modular angles |
| [**C10 · Vol 10**](appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md) | `3637`–`4040` | $a = d$ ($\pm\sqrt{b/c}$) or $z^2 - mz - b = 0$ | Cobweb staircases between $y = g(x)$ and diagonal $y = x$ contracting at $\lvert g'(z_+) \rvert \lt 1$ | Generates exact rational convergents into Golden Ratio $\varphi$, Silver Ratio $1 + \sqrt{2}$, and $\sqrt{N}$ |
| [**C11 · Vol 11**](appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md) | `4041`–`4444` | Zero-trace $a + d = 0$ | Closed rectangular period-2 cobweb boxes satisfying $g(g(x)) = x$ identically | Every non-fixed spoke mirrors a partner spoke; perturbing $-br \to -br + \varepsilon$ awakens degree-2 Julia fractals |

### Quick Decision Tree: "Which Volume Should I Open?"

- Want the **two Chapter 1 worked examples** (`12:72` and `12:60`) and standard unit-asymptote hyperbolas? Open [**Volume 01**](appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md).
- Working on **Newsvendor inventory critical fractiles** $F^{\ast} = \frac{c_u}{c_u + c_o}$ or diminishing-return saturation curves? Open [**Volume 02**](appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md) or [**Volume 04**](appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md).
- Exploring **Euler's number $e$**, exponential growth tangents, and Cayley circle maps? Open [**Volume 06**](appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md).
- Studying **fractional poles & dense tick dials** (72–144 ticks) or **pure inverse laws** ($P = k/V$)? Open [**Volume 07**](appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md) or [**Volume 08**](appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md).
- Studying **Golden Ratio cobweb orbits**, **square-root convergents**, or **period-2 involutions bordering degree-2 fractals**? Open [**Volume 10**](appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md) or [**Volume 11**](appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md).

---

## 5. Notation Conventions Used Throughout This Textbook

- **Extended Complex Plane ($\Phi$):** Always denoted by capital Phi ($\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$), framing complex numbers geometrically as fractal vectors or endpoints of rotation vectors anchored at the origin.
- **Standard Normal CDF ($\Phi_{\text{norm}}$):** Always carries the explicit subscript `norm` so it is never confused with the extended complex plane $\Phi$.
- **Table Formatting in Volumes 01–11:** Teaching commentaries and headers use full LaTeX MathJax, while the 404 catalog rows per Volume use clean Unicode math (`x²`, true minus `−`, parenthesized fractional slopes like `(1/4)x`) so every Volume loads instantaneously on GitHub with zero `"Unable to render expression."` quota cutoffs.
