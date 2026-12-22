# SVH Unified Textbook — From Basic Fractions to Calibrated Argand Clocks on $\Phi$

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)

This GitHub-native textbook repository opens with **Chapter 1**, built directly upon *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*. It starts from **basic arithmetic fractions** and provides a complete, step-by-step manual for mapping **any single-variable rational function $R(x)$** onto its own calibrated directly proportional Argand circle — worked in full detail on $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ ($12 : 60$ clock, $72$ sixth-hour ticks), compared side-by-side against $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ ($12 : 72$ clock, $48$ quarter-ticks) and the **Newsvendor critical fractile** $\phi(x) = \frac{x}{x + 1}$, with full limits, derivatives, concavity, **explicit tangent lines on every Cartesian graph and Argand circle**, and complex-plane fractals on $\Phi = \mathbb{C} \cup \{\infty\}$.

---

## Read Chapter 1

- [**Chapter 1 — From Basic Fractions to Calibrated Argand Clocks on $\Phi$**](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md)

---

## Visual Figure Index (7 Reproducible Vector SVGs)

All seven diagrams are generated from exact mathematical equations by [`scripts/generate_figures.rb`](scripts/generate_figures.rb) with explicit light-canvas backgrounds for crisp viewing in both GitHub Light Mode and GitHub Dark Mode:

| Figure | File | Core Concept Illustrated |
| :---: | :--- | :--- |
| **1.1** | [`figures/fig_01_qx_basic_fractions_and_cartesian_tangents.svg`](figures/fig_01_qx_basic_fractions_and_cartesian_tangents.svg) | Basic fraction bridge + factoring $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ with dual Euclidean GCD locks ($2(x-5)$, $4(x+1)$) alongside $g(x) = 1 + \frac{2}{x+1}$ and three exact Cartesian tangent lines ($T_0, T_1, T_3$) |
| **1.2** | [`figures/fig_02_qx_adjusted_12_60_argand_clock.svg`](figures/fig_02_qx_adjusted_12_60_argand_clock.svg) | Custom-calibrated **$12 : 60$ Argand clock** ($k = 5$, $72$ outer sixth-ticks at $5^\circ$, $60$ inner $1:5$ units at $6^\circ$) laying out $(x,\; g(x),\; 5g(x),\; g'(x))$ with explicit rim tangent lines and the $\sqrt{2}$ isometric ring |
| **1.3** | [`figures/fig_03_qx_mobius_circles_and_tangents_on_phi.svg`](figures/fig_03_qx_mobius_circles_and_tangents_on_phi.svg) | Concentric Möbius circle images for $g(z)$ ($\lvert z \rvert = 1$ unrolling into $\operatorname{Re}(w) = 2$, orbit into $\sqrt{3}$) and Apollonius circles $\left\lvert \frac{z+3}{z+1} \right\rvert = k$, both displaying orthogonal circle tangent lines |
| **1.4** | [`figures/fig_04_rx_classic_12_72_tangents_and_clock.svg`](figures/fig_04_rx_classic_12_72_tangents_and_clock.svg) | Classic reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6} \to f(x) = 1 + \frac{1}{x+2}$: three exact Cartesian tangent lines ($T_{-1}, T_0, T_2$) paired with its $12 : 72$ (48-tick) Argand clock and rim tangents |
| **1.5** | [`figures/fig_05_newsvendor_tangents_and_argand_circle.svg`](figures/fig_05_newsvendor_tangents_and_argand_circle.svg) | Newsvendor critical fractile $\phi(x) = \frac{x}{x+1} = \frac{3 - g(x)}{2}$: three exact Cartesian tangent lines ($x = 0, 1, 3$) paired with its $12 : 72$ Argand circle, rim tangents, Normal $z^*$, and reciprocal mirror symmetry |
| **1.6** | [`figures/fig_06_universal_any_rational_fraction_circles.svg`](figures/fig_06_universal_any_rational_fraction_circles.svg) | Universal proof for **any** rational fraction $f(z) = \frac{az+b}{cz+d}$: Apollonius ratio circles with rim tangent, pole-to-asymptote inversion with $-2\theta$ tangent spin, and $1 : k$ conjugacy |
| **1.7** | [`figures/fig_07_mobius_circles_and_fractal_bridge.svg`](figures/fig_07_mobius_circles_and_fractal_bridge.svg) | Concentric Möbius images of $f(z)$ alongside the 400-circle 6-fold fractal ($D = \frac{\ln 7}{\ln 3} \approx 1.7712$) seated inside the $12 : 72$ clock and perturbed degree-2 Julia maps $R_\varepsilon, Q_\varepsilon$ |

---

## Repository Structure

```text
06_SVH_GitHub_Textbook/
├── README.md
├── LICENSE.md
├── GITHUB_PUSH_GUIDE.md
├── .gitignore
├── chapters/
│   └── Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md
├── figures/
│   ├── fig_01_qx_basic_fractions_and_cartesian_tangents.svg
│   ├── fig_02_qx_adjusted_12_60_argand_clock.svg
│   ├── fig_03_qx_mobius_circles_and_tangents_on_phi.svg
│   ├── fig_04_rx_classic_12_72_tangents_and_clock.svg
│   ├── fig_05_newsvendor_tangents_and_argand_circle.svg
│   ├── fig_06_universal_any_rational_fraction_circles.svg
│   └── fig_07_mobius_circles_and_fractal_bridge.svg
└── scripts/
    ├── generate_figures.rb
    └── audit_repo.rb
```

---

## Reproducing Figures & Running Audits

Zero external gems or packages are required on macOS:

```zsh
/usr/bin/ruby scripts/generate_figures.rb
/usr/bin/ruby scripts/audit_repo.rb
```

See [`GITHUB_PUSH_GUIDE.md`](GITHUB_PUSH_GUIDE.md) for the three-line commands to connect your GitHub remote and push once your Personal Access Token is ready.

---

## Notation & Legal Notice

- The extended complex plane is denoted exclusively by capital Phi ($\Phi = \mathbb{C} \cup \{\infty\}$); the standard Normal CDF is denoted $\Phi_{\text{norm}}$.
- Complex numbers are framed geometrically as fractal vectors or endpoints of rotation vectors anchored at the origin.
- Non-factorial exclamation marks are omitted throughout prose and figure labels.
- See [`LICENSE.md`](LICENSE.md) for 17 U.S.C. § 102(b) public-commons attribution and SVH prose/diagram copyright terms.
