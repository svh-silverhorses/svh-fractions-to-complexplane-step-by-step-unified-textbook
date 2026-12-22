# Chapter 2 — Eleven Rational-Function Classifications & The 4,444-Clock Critical-Fractile Atlas

*An Illustrated Teaching Tour Across 11 Distinct Single-Variable Rational Classifications — Interleaving Function Graphs, Calibrated Argand Clocks, Tangent Lines, Derivatives, Euler's Number $e$, and 4,444 Machine-Verified Rational Clocks (`CLK-0001` through `CLK-4444`)*

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Verified Atlas Size:** Exactly **4,444** distinct single-variable rational expressions (`11 Classifications × 404 Clocks = 4,444`, stopped cleanly at `CLK-4444`)  
> **Full Machine-Readable CSV:** [`data/SVH_4444_Rational_Argand_Clocks.csv`](../data/SVH_4444_Rational_Argand_Clocks.csv)  
> **Reproducible Generator:** [`scripts/generate_appendix_4444.rb`](../scripts/generate_appendix_4444.rb)  
> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH prose, classification atlas, teaching commentaries, and reproducible SVG diagrams; primary sources credited in Section 2.13.

---

## 2.1 Why Split 4,444 Rational Functions Into Eleven Illustrated Classifications

Memorizing algebraic formulas in isolation rarely builds lasting intuition. What transforms a student into a confident mathematical thinker is **seeing how one family's geometry mutates into the next** as you shift a pole, flip a residue sign, lift an asymptote, approximate Euler's number $e^x$, or lock a trace-zero involution onto a circle.

In this chapter, we sprinkle **fourteen custom vector graphics** and **rotating teaching commentaries** (cycling through **tangent lines**, **derivatives**, **Euler's number $e$**, **actual function graphs**, **clock tick calibration**, and **complex-plane fractals**) directly across all **11 classifications**. Each classification opens with its own illustrated two-panel diagram, a clear plain-English teaching note, a 6-row showcase table right here in Chapter 2, and a direct link to its complete **404-entry Volume** (`Vol_01` through `Vol_11`, totaling $11 \times 404 = 4{,}444$ clocks — kept cleanly modular so every single table renders instantaneously with full LaTeX on GitHub).

### Quick Navigation Across All 11 Volumes (`CLK-0001` – `CLK-4444`)

| Volume | Entries | Rational Classification | Signature Property | Complete 404-Clock File |
| :---: | :---: | :--- | :--- | :--- |
| **Vol 01** | `CLK-0001`–`0404` | Unit-Asymptote Positive-Residue Clocks (A = 1, K > 0) | Concave-up right branch ($A=1, K>0$); includes Ch.1 flagships `12:72` & `12:60` | [`Vol_01_Unit_Asymptote_Positive_Residue.md`](../appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md) |
| **Vol 02** | `CLK-0405`–`0808` | Newsvendor Critical-Fractile Clocks (A = 1, K < 0) | Concave-down probability $\phi(x) \in [0, 1)$ feeding Normal $z^*$ | [`Vol_02_Newsvendor_Critical_Fractiles.md`](../appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md) |
| **Vol 03** | `CLK-0809`–`1212` | Multi-Asymptote Floor Clocks (A = 2..7, K > 0) | Vertical staircase ($A = 2..7$); identical slope profile, rotated asymptote spoke | [`Vol_03_Multi_Asymptote_Positive_Floor.md`](../appendix_4444/Vol_03_Multi_Asymptote_Positive_Floor.md) |
| **Vol 04** | `CLK-1213`–`1616` | Saturation Ceiling & Kinetics Clocks (A = 2..7, K < 0) | Rising Michaelis–Menten saturation ceilings ($A = 2..7, K < 0$) | [`Vol_04_Saturation_Ceiling_Kinetics.md`](../appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md) |
| **Vol 05** | `CLK-1617`–`2020` | Positive-Pole Mirror Clocks (z_pole > 0) | Pole on positive axis ($z_p > 0$); reversed origin concavity $g''(0)$ | [`Vol_05_Positive_Pole_Mirror_Concavity.md`](../appendix_4444/Vol_05_Positive_Pole_Mirror_Concavity.md) |
| **Vol 06** | `CLK-2021`–`2424` | Euler's Number e & Padé/Cayley Rational Clocks | Matches $e^x$, tangent $y = 1+x$, and curvature $1$ via Padé/Cayley circles | [`Vol_06_Euler_e_Pade_Cayley_Clocks.md`](../appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md) |
| **Vol 07** | `CLK-2425`–`2828` | Fractional-Pole Non-Monic Clocks (c = 2..6) | Non-monic fractional poles $-d/c$ & fractional asymptotes $a/c$ | [`Vol_07_Fractional_Pole_Non_Monic.md`](../appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md) |
| **Vol 08** | `CLK-2829`–`3232` | Proper Zero-Asymptote Reciprocal Clocks (A = 0) | Proper fractions ($\deg P < \deg Q$, $A = 0$); constant-area tangent triangles | [`Vol_08_Proper_Zero_Asymptote_Hyperbolas.md`](../appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md) |
| **Vol 09** | `CLK-3233`–`3636` | Negative-Asymptote Inverted Clocks (A < 0) | Negative asymptotes ($A < 0$); inverted reflections below $x$-axis | [`Vol_09_Negative_Asymptote_Reflections.md`](../appendix_4444/Vol_09_Negative_Asymptote_Reflections.md) |
| **Vol 10** | `CLK-3637`–`4040` | Metallic-Ratio & Square-Root Fixed-Point Clocks | Cobweb orbits settling into Golden $\varphi$, Silver $1+\sqrt{2}$, and $\sqrt{N}$ | [`Vol_10_Metallic_Ratio_Cobweb_Orbits.md`](../appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md) |
| **Vol 11** | `CLK-4041`–`4444` | Exact Period-2 Involutions & Fractal Threshold Clocks | Exact Period-2 mirrors ($g(g(z)) = z$) on the threshold of degree-2 fractals | [`Vol_11_Period2_Involutions_and_Fractals.md`](../appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md) |

![Figure 2.1: Six-family showcase of calibrated fractional Argand clocks](../figures/fig_08_six_family_argand_clock_gallery.svg)

![Figure 2.2: Paired Cartesian hyperbolas and exact origin tangent lines](../figures/fig_09_six_family_cartesian_tangent_gallery.svg)

![Figure 2.3: Quantitative atlas of all 4,444 verified rational critical-fractile clocks](../figures/fig_10_4444_critical_fractile_atlas_distribution.svg)

*Figures 2.1–2.3 give the bird's-eye map across all 4,444 verified clocks: representative calibrated Argand wheels (Fig. 2.1), their paired Cartesian tangent graphs (Fig. 2.2), and all 4,444 clocks plotted along the Normal critical-fractile curve $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ alongside their top 9 outer tick counts (Fig. 2.3).*

---

## 2.2 Class 01 — Unit-Asymptote Positive-Residue Clocks (A = 1, K > 0)

> **Teaching Commentary — Tangent Lines & Concavity ($g''$):**  
> Start by watching the red tangent line in Figure 2.4 kiss the blue hyperbola at $(0, 1.5)$. Why does that straight line stay strictly **underneath** the entire right branch for every $x \gt -2$? Compute one more derivative: $g''(x) = \frac{2K}{(x - z_{\text{pole}})^3}$. Because $K \gt 0$ and $(x - z_{\text{pole}}) \gt 0$, $g''(x)$ is strictly positive — the curve bends upward like a bowl, so every tangent line acts as a supporting floor beneath it. Meanwhile, on the right-hand Argand circle, the dashed crimson rim tangent touches the $45^\circ$ spoke at an exact $90^\circ$ angle.

![Class 01 — Unit-Asymptote Positive-Residue Clocks (A = 1, K > 0)](../figures/fig_11_class01_unit_asymptote_clocks.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-0001` | $\frac{x^2 - 9}{x^2 - x - 6}$ | $1 + \frac{1}{x + 2}$ | $(3,\; \frac{6}{5})$ | $-2$ | $y = \frac{3}{2} - \frac{1}{4}x$ | **12:72** | 120 | 0.667 / +0.43 | $\frac{5}{4}$ |
| `CLK-0002` | $\frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ | $1 + \frac{2}{x + 1}$ | $(5,\; \frac{4}{3})$ | $-1$ | $y = 3 - 2x$ | **12:60** | 72 | 0.333 / -0.43 | $2$ |
| `CLK-0003` | $\frac{x^2 + x - 2}{x^2 - 1}$ | $1 + \frac{1}{x + 1}$ | $(1,\; \frac{3}{2})$ | $-1$ | $y = 2 - x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-0135` | $\frac{x^2 + x - 12}{x^2 - x - 6}$ | $1 + \frac{2}{x + 2}$ | $(3,\; \frac{7}{5})$ | $-2$ | $y = 2 - \frac{1}{2}x$ | **12:72** | 120 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-0269` | $\frac{x^2 + x - 30}{x^2 - 2x - 15}$ | $1 + \frac{3}{x + 3}$ | $(5,\; \frac{11}{8})$ | $-3$ | $y = 2 - \frac{1}{3}x$ | **12:36** | 144 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-0404` | $\frac{x^2 - 64}{x^2 - 4x - 32}$ | $1 + \frac{4}{x + 4}$ | $(8,\; \frac{4}{3})$ | $-4$ | $y = 2 - \frac{1}{4}x$ | **12:48** | 144 | 0.500 / +0.00 | $\frac{3}{2}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md`](../appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md) (`CLK-0001` – `CLK-0404`)

---

## 2.3 Class 02 — Newsvendor Critical-Fractile Clocks (A = 1, K < 0)

> **Teaching Commentary — Euler's Number $e$ Inside the Normal Bell Curve & Diminishing Derivatives:**  
> In Class 02, flipping $K$ from positive to negative turns our hyperbola into the **Newsvendor critical fractile** $\phi(x) = 1 - \frac{\kappa}{x + m} \in [0, 1)$. Now $g''(x) \lt 0$ (concave down), so every tangent line sits strictly **above** the curve. Notice how **Euler's number $e \approx 2.71828$** steps straight onto center stage here: converting the rational fractile $F^* = \phi(x)$ into safety-stock standard deviations $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ integrates the Gaussian bell density $\frac{1}{\sqrt{2\pi}} e^{-t^2/2}$. Because $\phi'(x) = \frac{\kappa}{(x+m)^2}$ collapses rapidly as $x$ increases, every extra percentage point near $99\%$ demands exponentially steeper shortage-cost ratios.

![Class 02 — Newsvendor Critical-Fractile Clocks (A = 1, K < 0)](../figures/fig_12_class02_newsvendor_normal_e_bridge.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-0405` | $\frac{x^2 - x}{x^2 - 1}$ | $1 - \frac{1}{x + 1}$ | $(1,\; \frac{1}{2})$ | $-1$ | $y = 0 + x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-0406` | $\frac{x^2 - 3x}{x^2 - 2x - 3}$ | $1 - \frac{1}{x + 1}$ | $(3,\; \frac{3}{4})$ | $-1$ | $y = 0 + x$ | **12:36** | 48 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-0407` | $\frac{x^2 - 2x}{x^2 - x - 2}$ | $1 - \frac{1}{x + 1}$ | $(2,\; \frac{2}{3})$ | $-1$ | $y = 0 + x$ | **12:24** | 72 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-0539` | $\frac{x^2 - 9}{x^2 + 2x - 15}$ | $1 - \frac{2}{x + 5}$ | $(3,\; \frac{3}{4})$ | $-5$ | $y = \frac{3}{5} + \frac{2}{25}x$ | **12:60** | 120 | 0.667 / +0.43 | $\frac{4}{5}$ |
| `CLK-0673` | $\frac{x^2 - 25}{x^2 + 2x - 35}$ | $1 - \frac{2}{x + 7}$ | $(5,\; \frac{5}{6})$ | $-7$ | $y = \frac{5}{7} + \frac{2}{49}x$ | **12:84** | 144 | 0.750 / +0.67 | $\frac{6}{7}$ |
| `CLK-0808` | $\frac{x^2 - 6x - 16}{x^2 - 64}$ | $1 - \frac{6}{x + 8}$ | $(8,\; \frac{5}{8})$ | $-8$ | $y = \frac{1}{4} + \frac{3}{32}x$ | **12:96** | 96 | 0.333 / -0.43 | $\frac{5}{8}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md`](../appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md) (`CLK-0405` – `CLK-0808`)

---

## 2.4 Class 03 — Multi-Asymptote Floor Clocks (A = 2..7, K > 0)

> **Teaching Commentary — Reading Actual Function Graphs — Vertical Shifts vs. Invariant Slopes:**  
> Look at the stacked blue, violet, and green hyperbolas in Figure 2.6 ($A = 2, 3, 4$). Adding a constant whole number $A$ lifts the horizontal asymptote cleanly upward like floors in a building, yet **differentiating a constant yields zero** ($\frac{d}{dx}[A] = 0$). That means all three curves share the **exact same derivative** $g'(x) = -\frac{K}{(x - z_{\text{pole}})^2}$ and strictly parallel tangent lines at every vertical slice $x$, while on the Argand clock the asymptote spoke simply rotates forward by $30^\circ$ per integer step in $A$.

![Class 03 — Multi-Asymptote Floor Clocks (A = 2..7, K > 0)](../figures/fig_13_class03_multi_asymptote_staircase.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-0809` | $\frac{2x^2 + x - 3}{x^2 - 1}$ | $2 + \frac{1}{x + 1}$ | $(1,\; \frac{5}{2})$ | $-1$ | $y = 3 - x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{5}{2}$ |
| `CLK-0810` | $\frac{2x^2 - x - 6}{x^2 - x - 2}$ | $2 + \frac{1}{x + 1}$ | $(2,\; \frac{7}{3})$ | $-1$ | $y = 3 - x$ | **12:24** | 72 | 0.500 / +0.00 | $\frac{5}{2}$ |
| `CLK-0811` | $\frac{2x^2 - 3x - 9}{x^2 - 2x - 3}$ | $2 + \frac{1}{x + 1}$ | $(3,\; \frac{9}{4})$ | $-1$ | $y = 3 - x$ | **12:36** | 48 | 0.500 / +0.00 | $\frac{5}{2}$ |
| `CLK-0943` | $\frac{2x^2 - 2x - 40}{x^2 - 2x - 15}$ | $2 + \frac{2}{x + 3}$ | $(5,\; \frac{9}{4})$ | $-3$ | $y = \frac{8}{3} - \frac{2}{9}x$ | **12:36** | 144 | 0.600 / +0.25 | $\frac{7}{3}$ |
| `CLK-1077` | $\frac{2x^2 - 5x - 117}{x^2 - 4x - 45}$ | $2 + \frac{3}{x + 5}$ | $(9,\; \frac{31}{14})$ | $-5$ | $y = \frac{13}{5} - \frac{3}{25}x$ | **12:60** | 120 | 0.625 / +0.32 | $\frac{23}{10}$ |
| `CLK-1212` | $\frac{2x^2 + 11x - 76}{x^2 + 3x - 28}$ | $2 + \frac{5}{x + 7}$ | $(4,\; \frac{27}{11})$ | $-7$ | $y = \frac{19}{7} - \frac{5}{49}x$ | **12:84** | 96 | 0.583 / +0.21 | $\frac{33}{14}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_03_Multi_Asymptote_Positive_Floor.md`](../appendix_4444/Vol_03_Multi_Asymptote_Positive_Floor.md) (`CLK-0809` – `CLK-1212`)

---

## 2.5 Class 04 — Saturation Ceiling & Kinetics Clocks (A = 2..7, K < 0)

> **Teaching Commentary — Derivatives in Saturation Kinetics (Michaelis–Menten Curves):**  
> Class 04 models every real-world ceiling phenomenon where output starts small, climbs steeply, and then levels off against a finite capacity $y = A$ (enzyme reaction rates, factory throughput saturation, and learning curves). Look at the origin tangent line in Figure 2.7: at $x = 0$, the slope $g'(0) = \frac{\lvert K \rvert}{z_{\text{pole}}^2}$ captures the **initial startup speed**, while the distance to the pole $\lvert z_{\text{pole}} \rvert$ sets the exact half-saturation midpoint where output reaches halfway to the ceiling.

![Class 04 — Saturation Ceiling & Kinetics Clocks (A = 2..7, K < 0)](../figures/fig_14_class04_saturation_ceiling_tangents.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-1213` | $\frac{2x^2 - x - 1}{x^2 - 1}$ | $2 - \frac{1}{x + 1}$ | $(1,\; \frac{3}{2})$ | $-1$ | $y = 1 + x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-1214` | $\frac{2x^2 - 3x - 2}{x^2 - x - 2}$ | $2 - \frac{1}{x + 1}$ | $(2,\; \frac{5}{3})$ | $-1$ | $y = 1 + x$ | **12:24** | 72 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-1215` | $\frac{2x^2 - 5x - 3}{x^2 - 2x - 3}$ | $2 - \frac{1}{x + 1}$ | $(3,\; \frac{7}{4})$ | $-1$ | $y = 1 + x$ | **12:36** | 48 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-1347` | $\frac{2x^2 - 6x - 20}{x^2 - 2x - 15}$ | $2 - \frac{2}{x + 3}$ | $(5,\; \frac{7}{4})$ | $-3$ | $y = \frac{4}{3} + \frac{2}{9}x$ | **12:36** | 144 | 0.600 / +0.25 | $\frac{5}{3}$ |
| `CLK-1481` | $\frac{2x^2 - 11x - 63}{x^2 - 4x - 45}$ | $2 - \frac{3}{x + 5}$ | $(9,\; \frac{25}{14})$ | $-5$ | $y = \frac{7}{5} + \frac{3}{25}x$ | **12:60** | 120 | 0.625 / +0.32 | $\frac{17}{10}$ |
| `CLK-1616` | $\frac{2x^2 + x - 36}{x^2 + 3x - 28}$ | $2 - \frac{5}{x + 7}$ | $(4,\; \frac{17}{11})$ | $-7$ | $y = \frac{9}{7} + \frac{5}{49}x$ | **12:84** | 96 | 0.583 / +0.21 | $\frac{23}{14}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md`](../appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md) (`CLK-1213` – `CLK-1616`)

---

## 2.6 Class 05 — Positive-Pole Mirror Clocks (z_pole > 0)

> **Teaching Commentary — Mirror Poles — How Crossing Zero Flips Concavity & Tangent Sides:**  
> What happens when you move the vertical wall $z_{\text{pole}}$ across the $y$-axis onto the **positive** side ($z_{\text{pole}} \gt 0$)? Look at Figure 2.8: the origin $x = 0$ now sits on the **left** branch ($x \lt z_{\text{pole}}$). Plugging $x = 0$ into $g''(0) = \frac{2K}{(-z_{\text{pole}})^3} = -\frac{2K}{z_{\text{pole}}^3}$ flips the sign of curvature. Every origin tangent line immediately switches from hugging the underside of the curve to resting cleanly on top of it, and the $\Phi$ unrolling line shifts from $A + \frac{K}{2\lvert p \rvert}$ to $A - \frac{K}{2p}$.

![Class 05 — Positive-Pole Mirror Clocks (z_pole > 0)](../figures/fig_15_class05_positive_pole_mirror_concavity.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-1617` | $\frac{x^2 + x}{x^2 - 1}$ | $1 + \frac{1}{x - 1}$ | $(-1,\; \frac{1}{2})$ | $1$ | $y = 0 - x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-1618` | $\frac{x^2 + 2x}{x^2 + x - 2}$ | $1 + \frac{1}{x - 1}$ | $(-2,\; \frac{2}{3})$ | $1$ | $y = 0 - x$ | **12:24** | 72 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-1619` | $\frac{x^2 + 3x}{x^2 + 2x - 3}$ | $1 + \frac{1}{x - 1}$ | $(-3,\; \frac{3}{4})$ | $1$ | $y = 0 - x$ | **12:36** | 48 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-1751` | $\frac{x^2 - 7x + 12}{x^2 - 6x + 8}$ | $1 - \frac{1}{x - 2}$ | $(4,\; \frac{1}{2})$ | $2$ | $y = \frac{3}{2} + \frac{1}{4}x$ | **12:96** | 48 | 0.667 / +0.43 | $\frac{5}{4}$ |
| `CLK-1885` | $\frac{x^2 - 1}{x^2 - 3x - 4}$ | $1 + \frac{3}{x - 4}$ | $(-1,\; \frac{2}{5})$ | $4$ | $y = \frac{1}{4} - \frac{3}{16}x$ | **12:48** | 120 | 0.571 / +0.18 | $\frac{5}{8}$ |
| `CLK-2020` | $\frac{x^2 - 11x + 18}{x^2 - 7x + 10}$ | $1 - \frac{4}{x - 5}$ | $(2,\; \frac{7}{3})$ | $5$ | $y = \frac{9}{5} + \frac{4}{25}x$ | **12:120** | 144 | 0.556 / +0.14 | $\frac{7}{5}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_05_Positive_Pole_Mirror_Concavity.md`](../appendix_4444/Vol_05_Positive_Pole_Mirror_Concavity.md) (`CLK-1617` – `CLK-2020`)

---

## 2.7 Class 06 — Euler's Number e & Padé/Cayley Rational Clocks

> **Teaching Commentary — Euler's Number $e$, Padé Fractions, and the Cayley Circle Map:**  
> Here is one of the cleanest miracles in all of calculus (Figure 2.9). Take Euler's exponential function $e^x = 1 + x + \frac{x^2}{2} + \frac{x^3}{6} + \dots$, defined by the limit $\lim_{n \to \infty} (1 + \frac{x}{n})^n$ and famous for being its **own derivative** ($\frac{d}{dx} e^x = e^x$). Now compare the green dashed curve $y = e^x$ directly against our rational fraction `CLK-2021`, $g(x) = \frac{2 + x}{2 - x} = -1 - \frac{4}{x - 2}$: at $x = 0$, BOTH satisfy $y(0) = 1$, BOTH share the **exact tangent line $y = 1 + x$**, and BOTH share the **exact curvature $y''(0) = 1$**. Even better, feeding purely imaginary inputs $z = it$ into $\frac{2 + it}{2 - it}$ gives modulus $\frac{\sqrt{4 + t^2}}{\sqrt{4 + t^2}} = 1$ — mapping the entire imaginary line straight onto the **unit Argand circle $e^{i\theta}$**.

![Class 06 — Euler's Number e & Padé/Cayley Rational Clocks](../figures/fig_16_class06_euler_e_pade_cayley_circle.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-2021` | $\frac{-x^2 - x + 2}{x^2 - 3x + 2}$ | $-1 - \frac{4}{x - 2}$ | $(1,\; 3)$ | $2$ | $y = 1 + x$ | **12:24** | 48 | 0.333 / -0.43 | $0$ |
| `CLK-2022` | $\frac{-x^2 + x + 2}{x^2 - 3x + 2}$ | $-1 - \frac{2}{x - 1}$ | $(2,\; -3)$ | $1$ | $y = 1 + 2x$ | **12:24** | 48 | 0.333 / -0.43 | $0$ |
| `CLK-2023` | $\frac{-x^2 - 3x + 4}{x^2 - 5x + 4}$ | $-1 - \frac{8}{x - 4}$ | $(1,\; \frac{5}{3})$ | $4$ | $y = 1 + \frac{1}{2}x$ | **12:48** | 72 | 0.333 / -0.43 | $0$ |
| `CLK-2155` | $\frac{-5x^2 + x + 42}{5x^2 - 29x + 42}$ | $-1 - \frac{28}{5(x - \frac{14}{5})}$ | $(3,\; -29)$ | $\frac{14}{5}$ | $y = 1 + \frac{5}{7}x$ | **12:48** | 48 | 0.333 / -0.43 | $0$ |
| `CLK-2289` | $\frac{-3x^2 - 6x - 3}{x^2 - 1}$ | $-3 - \frac{6}{x - 1}$ | $(-1,\; 0)$ | $1$ | $y = 3 + 6x$ | **12:48** | 48 | 0.143 / -1.07 | $0$ |
| `CLK-2424` | $\frac{-x^2 - 3x + 18}{x^2 - 5x + 6}$ | $-1 - \frac{8}{x - 2}$ | $(3,\; -9)$ | $2$ | $y = 3 + 2x$ | **12:72** | 48 | 0.200 / -0.84 | $1$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md`](../appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md) (`CLK-2021` – `CLK-2424`)

---

## 2.8 Class 07 — Fractional-Pole Non-Monic Clocks (c = 2..6)

> **Teaching Commentary — Fractional Poles & Why Clock Tick Counts Jump to 72, 96, or 144:**  
> In Class 07, the leading denominator coefficient $c \in \{2, 3, 4, 5, 6\}$ forces the pole itself to become a genuine non-integer fraction ($z_{\text{pole}} = -\frac{1}{2}, -\frac{2}{3}, -\frac{3}{4}, \dots$). Watch what happens to the derivative: because $(cx + d)^2$ sits in the denominator, $g'(x) = \frac{ad - bc}{(cx + d)^2}$ gains an extra factor of $c^2$ sensitivity near the pole. Simultaneously, our 7-Step Clock Calibration computes $\operatorname{lcm}$ across fractional asymptotes $a/c$ and fractional hole limits, automatically subdividing the Argand rim into 72, 96, 120, or 144 crisp ticks so no fraction ever falls between marks.

![Class 07 — Fractional-Pole Non-Monic Clocks (c = 2..6)](../figures/fig_17_class07_fractional_pole_high_ticks.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-2425` | $\frac{x^2 - 1}{2x^2 - x - 1}$ | $\frac{1}{2} + \frac{1}{4(x + \frac{1}{2})}$ | $(1,\; \frac{2}{3})$ | $-\frac{1}{2}$ | $y = 1 - x$ | **12:48** | 72 | 0.667 / +0.43 | $\frac{3}{4}$ |
| `CLK-2426` | $\frac{x^2 - x - 2}{2x^2 - 3x - 2}$ | $\frac{1}{2} + \frac{1}{4(x + \frac{1}{2})}$ | $(2,\; \frac{3}{5})$ | $-\frac{1}{2}$ | $y = 1 - x$ | **12:24** | 120 | 0.667 / +0.43 | $\frac{3}{4}$ |
| `CLK-2427` | $\frac{x^2 - 2x - 3}{2x^2 - 5x - 3}$ | $\frac{1}{2} + \frac{1}{4(x + \frac{1}{2})}$ | $(3,\; \frac{4}{7})$ | $-\frac{1}{2}$ | $y = 1 - x$ | **12:36** | 96 | 0.667 / +0.43 | $\frac{3}{4}$ |
| `CLK-2559` | $\frac{3x^2 - x - 24}{2x^2 - 5x - 3}$ | $\frac{3}{2} + \frac{13}{4(x + \frac{1}{2})}$ | $(3,\; \frac{17}{7})$ | $-\frac{1}{2}$ | $y = 8 - 13x$ | **12:36** | 96 | 0.133 / -1.11 | $\frac{19}{4}$ |
| `CLK-2693` | $\frac{6x^2 + 20x + 16}{2x^2 + 5x + 2}$ | $3 + \frac{5}{2(x + \frac{1}{2})}$ | $(-2,\; \frac{4}{3})$ | $-\frac{1}{2}$ | $y = 8 - 10x$ | **12:24** | 72 | 0.167 / -0.97 | $\frac{11}{2}$ |
| `CLK-2828` | $\frac{3x^2 + 2x - 16}{2x^2 - x - 6}$ | $\frac{3}{2} + \frac{7}{4(x + \frac{3}{2})}$ | $(2,\; 2)$ | $-\frac{3}{2}$ | $y = \frac{8}{3} - \frac{7}{9}x$ | **12:72** | 72 | 0.462 / -0.10 | $\frac{25}{12}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md`](../appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md) (`CLK-2425` – `CLK-2828`)

---

## 2.9 Class 08 — Proper Zero-Asymptote Reciprocal Clocks (A = 0)

> **Teaching Commentary — Proper Fractions ($A = 0$) & The Constant-Area Tangent Triangle:**  
> Whenever numerator degree is strictly smaller than denominator degree ($a = 0 \implies A = 0$), the rational function reduces to a pure inverse-proportionality law $g(x) = \frac{K}{x - z_{\text{pole}}}$ (like Boyle's pressure-volume law $P = k/V$). Look at the shaded teal triangle under the red tangent line in Figure 2.11: for any pure hyperbola centered at its asymptotes, **every tangent line forms a right triangle with the two asymptotes whose area is strictly constant** ($\text{Area} = 2\lvert K \rvert$, completely independent of where on the curve you draw the tangent line).

![Class 08 — Proper Zero-Asymptote Reciprocal Clocks (A = 0)](../figures/fig_18_class08_proper_zero_asymptote_area.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-2829` | $\frac{x - 1}{x^2 - 1}$ | $\frac{1}{x + 1}$ | $(1,\; \frac{1}{2})$ | $-1$ | $y = 1 - x$ | **12:48** | 24 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-2830` | $\frac{x - 2}{x^2 - x - 2}$ | $\frac{1}{x + 1}$ | $(2,\; \frac{1}{3})$ | $-1$ | $y = 1 - x$ | **12:24** | 72 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-2831` | $\frac{x - 3}{x^2 - 2x - 3}$ | $\frac{1}{x + 1}$ | $(3,\; \frac{1}{4})$ | $-1$ | $y = 1 - x$ | **12:36** | 48 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-2963` | $\frac{x - 1}{3x^2 - 2x - 1}$ | $\frac{1}{3(x + \frac{1}{3})}$ | $(1,\; \frac{1}{4})$ | $-\frac{1}{3}$ | $y = 1 - 3x$ | **12:48** | 48 | 0.500 / +0.00 | $\frac{1}{2}$ |
| `CLK-3097` | $\frac{x - 3}{4x^2 - 15x + 9}$ | $\frac{1}{4(x - \frac{3}{4})}$ | $(3,\; \frac{1}{9})$ | $\frac{3}{4}$ | $y = -\frac{1}{3} - \frac{4}{9}x$ | **12:108** | 108 | 0.750 / +0.67 | $-\frac{1}{6}$ |
| `CLK-3232` | $\frac{x - 4}{6x^2 - 26x + 8}$ | $\frac{1}{6(x - \frac{1}{3})}$ | $(4,\; \frac{1}{22})$ | $\frac{1}{3}$ | $y = -\frac{1}{2} - \frac{3}{2}x$ | **12:96** | 96 | 0.667 / +0.43 | $-\frac{1}{4}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md`](../appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md) (`CLK-2829` – `CLK-3232`)

---

## 2.10 Class 09 — Negative-Asymptote Inverted Clocks (A < 0)

> **Teaching Commentary — Negative Outputs & Counterclockwise Wrap Around the Argand Dial:**  
> What does a negative output $g(0) \lt 0$ mean on a circular clock? Just as turning a clock hand backward $1$ hour from $12$ lands cleanly on $11$ ($-30^\circ \equiv 330^\circ$), Class 09 wraps negative rational heights counterclockwise around the $M : kM$ Argand circle via modular angle arithmetic $\theta(x) = (\frac{360^\circ}{M} g(x)) \bmod 360^\circ$. Meanwhile, the derivative $g'(x)$ still obeys the exact same inverse-square scaling law $\lvert g'(z) \rvert = \lvert K \rvert / \lvert z - z_{\text{pole}} \rvert^2$.

![Class 09 — Negative-Asymptote Inverted Clocks (A < 0)](../figures/fig_19_class09_negative_asymptote_reflections.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-3233` | $\frac{-x^2 - 4x + 5}{x^2 - 1}$ | $-1 - \frac{4}{x + 1}$ | $(1,\; -3)$ | $-1$ | $y = -5 + 4x$ | **12:48** | 48 | 0.200 / -0.84 | $-3$ |
| `CLK-3234` | $\frac{-x^2 - 3x + 10}{x^2 - x - 2}$ | $-1 - \frac{4}{x + 1}$ | $(2,\; -\frac{7}{3})$ | $-1$ | $y = -5 + 4x$ | **12:24** | 72 | 0.200 / -0.84 | $-3$ |
| `CLK-3235` | $\frac{-x^2 - 2x + 15}{x^2 - 2x - 3}$ | $-1 - \frac{4}{x + 1}$ | $(3,\; -2)$ | $-1$ | $y = -5 + 4x$ | **12:36** | 48 | 0.200 / -0.84 | $-3$ |
| `CLK-3367` | $\frac{-x^2 + 8x - 15}{x^2 - 9}$ | $-1 + \frac{8}{x + 3}$ | $(3,\; \frac{1}{3})$ | $-3$ | $y = \frac{5}{3} - \frac{8}{9}x$ | **12:108** | 72 | 0.273 / -0.60 | $\frac{1}{3}$ |
| `CLK-3501` | $\frac{-x^2 - 4x - 3}{x^2 + 7x + 6}$ | $-1 + \frac{3}{x + 6}$ | $(-1,\; -\frac{2}{5})$ | $-6$ | $y = -\frac{1}{2} - \frac{1}{12}x$ | **12:72** | 120 | 0.667 / +0.43 | $-\frac{3}{4}$ |
| `CLK-3636` | $\frac{-x^2 + 3x - 2}{2x^2 - 3x - 2}$ | $-\frac{1}{2} + \frac{3}{4(x + \frac{1}{2})}$ | $(2,\; -\frac{1}{5})$ | $-\frac{1}{2}$ | $y = 1 - 3x$ | **12:24** | 120 | 0.400 / -0.25 | $\frac{1}{4}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_09_Negative_Asymptote_Reflections.md`](../appendix_4444/Vol_09_Negative_Asymptote_Reflections.md) (`CLK-3233` – `CLK-3636`)

---

## 2.11 Class 10 — Metallic-Ratio & Square-Root Fixed-Point Clocks

> **Teaching Commentary — Cobweb Diagrams, Contraction $\lvert g'(z_+) \rvert \lt 1$, and the Golden Ratio $\varphi$:**  
> Look closely at the crimson staircase bouncing between the curve $y = g(x)$ and the diagonal mirror $y = x$ in Figure 2.13 (`CLK-3637`, $g(x) = \frac{2x + 1}{x + 1}$). Every vertical step evaluates $g(z_n)$ and every horizontal bounce feeds that output right back in as $z_{n+1}$. Because the slope at the Golden Ratio fixed point $\varphi = \frac{1 + \sqrt{5}}{2} \approx 1.61803$ satisfies $\lvert g'(\varphi) \rvert = \frac{1}{(1 + \varphi)^2} \approx 0.1459 \lt 1$, the cobweb spirals inward nearly $7\times$ tighter on every single bounce, generating ratios of consecutive Fibonacci numbers ($rac{1}{1}, rac{3}{2}, rac{8}{5}, rac{21}{13}, dots$).

![Class 10 — Metallic-Ratio & Square-Root Fixed-Point Clocks](../figures/fig_20_class10_metallic_ratio_cobweb_orbits.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-3637` | $\frac{3x^2 - 5x - 2}{x^2 - x - 2}$ | $3 - \frac{2}{x + 1}$ | $(2,\; \frac{7}{3})$ | $-1$ | $y = 1 + 2x$ | **12:24** | 72 | 0.333 / -0.43 | $2$ |
| `CLK-3638` | $\frac{4x^2 - 7x - 2}{x^2 - x - 2}$ | $4 - \frac{3}{x + 1}$ | $(2,\; 3)$ | $-1$ | $y = 1 + 3x$ | **12:24** | 48 | 0.250 / -0.67 | $\frac{5}{2}$ |
| `CLK-3639` | $\frac{x^2 + 4x + 4}{x^2 + 3x + 2}$ | $1 + \frac{1}{x + 1}$ | $(-2,\; 0)$ | $-1$ | $y = 2 - x$ | **12:24** | 48 | 0.500 / +0.00 | $\frac{3}{2}$ |
| `CLK-3771` | $\frac{x^2 + 4x + 3}{3x^2 + 4x + 1}$ | $\frac{1}{3} + \frac{8}{9(x + \frac{1}{3})}$ | $(-1,\; -1)$ | $-\frac{1}{3}$ | $y = 3 - 8x$ | **12:48** | 72 | 0.273 / -0.60 | $\frac{5}{3}$ |
| `CLK-3905` | $\frac{2x^2 - 5x - 25}{2x^2 - 8x - 10}$ | $1 + \frac{3}{2(x + 1)}$ | $(5,\; \frac{5}{4})$ | $-1$ | $y = \frac{5}{2} - \frac{3}{2}x$ | **12:120** | 48 | 0.400 / -0.25 | $\frac{7}{4}$ |
| `CLK-4040` | $\frac{3x^2 + 5x + 2}{x^2 + 4x + 3}$ | $3 - \frac{7}{x + 3}$ | $(-1,\; -\frac{1}{2})$ | $-3$ | $y = \frac{2}{3} + \frac{7}{9}x$ | **12:36** | 72 | 0.300 / -0.52 | $\frac{11}{6}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md`](../appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md) (`CLK-3637` – `CLK-4040`)

---

## 2.12 Class 11 — Exact Period-2 Involutions & Fractal Threshold Clocks

> **Teaching Commentary — Period-2 Involutions ($g(g(z)) = z$) & Crossing Into Degree-2 Fractals:**  
> In Class 11, every matrix satisfies the **zero-trace symmetry** $a + d = 0$, which forces $g(g(z)) = z$ identically across the entire extended plane $\Phi$. Look at the closed crimson rectangle in Figure 2.14: start at $x = 0$, jump to $g(0) = -2$, feed $-2$ right back in, and you snap straight back to $0$ forever. On the Argand circle, every non-fixed spoke pairs up with a partner spoke in an exact period-2 mirror dance — until you add a nonzero complex perturbation $\varepsilon \neq 0$ to the unreduced numerator, breaking $(z - r)$ cancellation and shattering the smooth 2-cycle into a genuine **degree-2 rational Julia fractal**.

![Class 11 — Exact Period-2 Involutions & Fractal Threshold Clocks](../figures/fig_21_class11_period2_involution_fractals.svg)

**Showcase Sample (6 of 404 Verified Clocks in This Classification):**

| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^* \;/\; z^*$ | Line $\operatorname{Re}(w)$ |
| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `CLK-4041` | $\frac{x^2 + 2x + 1}{2x^2 + x - 1}$ | $\frac{1}{2} + \frac{3}{4(x - \frac{1}{2})}$ | $(-1,\; 0)$ | $\frac{1}{2}$ | $y = -1 - 3x$ | **12:48** | 24 | 0.400 / -0.25 | $-\frac{1}{4}$ |
| `CLK-4042` | $\frac{x^2 + 3x + 2}{2x^2 + 3x - 2}$ | $\frac{1}{2} + \frac{3}{4(x - \frac{1}{2})}$ | $(-2,\; \frac{1}{5})$ | $\frac{1}{2}$ | $y = -1 - 3x$ | **12:24** | 120 | 0.400 / -0.25 | $-\frac{1}{4}$ |
| `CLK-4043` | $\frac{x^2 + 4x + 3}{2x^2 + 5x - 3}$ | $\frac{1}{2} + \frac{3}{4(x - \frac{1}{2})}$ | $(-3,\; \frac{2}{7})$ | $\frac{1}{2}$ | $y = -1 - 3x$ | **12:36** | 96 | 0.400 / -0.25 | $-\frac{1}{4}$ |
| `CLK-4175` | $\frac{x^2 + x - 6}{5x^2 - 11x + 2}$ | $\frac{1}{5} + \frac{16}{25(x - \frac{1}{5})}$ | $(2,\; \frac{5}{9})$ | $\frac{1}{5}$ | $y = -3 - 16x$ | **12:24** | 144 | 0.238 / -0.71 | $-\frac{7}{5}$ |
| `CLK-4309` | $\frac{x^2 - x - 30}{6x^2 - 37x + 6}$ | $\frac{1}{6} + \frac{31}{36(x - \frac{1}{6})}$ | $(6,\; \frac{11}{35})$ | $\frac{1}{6}$ | $y = -5 - 31x$ | **12:72** | 144 | 0.162 / -0.99 | $-\frac{29}{12}$ |
| `CLK-4444` | $\frac{x^2 + 12x + 32}{2x^2 + 7x - 4}$ | $\frac{1}{2} + \frac{17}{4(x - \frac{1}{2})}$ | $(-4,\; -\frac{4}{9})$ | $\frac{1}{2}$ | $y = -8 - 17x$ | **12:48** | 144 | 0.105 / -1.25 | $-\frac{15}{4}$ |

**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md`](../appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md) (`CLK-4041` – `CLK-4444`)

---

## 2.13 Verification Audit & Primary Sources (17 U.S.C. § 102(b))

All **4,444** rational expressions (`CLK-0001` through `CLK-4444`, stopping cleanly at 4,444) were constructed and audited programmatically by [`scripts/generate_appendix_4444.rb`](../scripts/generate_appendix_4444.rb):

- **Strict Uniqueness:** 4,444 distinct unreduced rational fractions (`0` duplicates, `0` degenerate constant maps).
- **Calculus & Limit Verification:** Every entry cross-checked numerically for $R(0) = g(0)$ (error $\lt 10^{-8}$), removable-hole limit $\lim_{x \to r} R(x)$, central-difference origin derivative $g'(0)$, exact concavity $g''(0)$, and exact integer inner Argand clock spoke $k \cdot g(0)$.
- **Modular GitHub Architecture:** Split across 11 fast-loading Volumes (`404` entries each, with rotating teaching commentaries every 101 rows) plus the unified 4,444-row RFC 4180 dataset [`data/SVH_4444_Rational_Argand_Clocks.csv`](../data/SVH_4444_Rational_Argand_Clocks.csv).

### Primary Sources & Attribution

Under 17 U.S.C. § 102(b), rational functions, polynomial factorization, limits, derivatives, Euler's number $e$, Padé approximants, Möbius/Cayley transformations, Apollonius's circle theorem, and the Newsvendor critical fractile formula are uncopyrightable mathematical facts. Primary historical credits: Euclid (*Elements*, Books V & VII), Apollonius of Perga (*Plane Loci*), Leonhard Euler (*Introductio in analysin infinitorum*, 1748), Augustin-Louis Cauchy (1823), Arthur Cayley (1846), August Ferdinand Möbius (1855), Henri Padé (1892), Francis Ysidro Edgeworth (1888), Kenneth Arrow, Theodore Harris & Jacob Marschak (*Econometrica*, 1951), Leonor Michaelis & Maud Menten (1913), Gaston Julia (1918), and Pierre Fatou (1919).
