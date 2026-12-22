# SVH Unified Textbook — From Basic Fractions to Calibrated Argand Clocks on $\Phi$

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)

This GitHub-native textbook repository opens with **Chapter 1** (built directly upon *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*) and continues with **Chapter 2 & Appendix A**, a machine-verified atlas of **444 distinct single-variable rational expressions** (`CLK-001` through `CLK-444`, organized as $6 \times 74 = 444$) mapped onto their calibrated fractional Argand clocks, Cartesian tangent lines, critical fractiles ($F^*, z^*$), and complex-plane $\Phi$ unrolling lines.

---

## Chapters & Datasets

- [**Chapter 1 — From Basic Fractions to Calibrated Argand Clocks on $\Phi$**](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) — Basic arithmetic fractions, full worked derivation for $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ ($12 : 60$ clock, $72$ outer sixth-ticks), universal 7-step rational-to-clock protocol, classic $12 : 72$ reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$, Newsvendor critical fractiles $\phi(x) = \frac{x}{x + 1} = \frac{3 - g(x)}{2}$, Apollonius ratio circles, and fractals on $\Phi$.
- [**Chapter 2 & Appendix A — The 444-Entry Rational Expression & Fractional Argand Clock Critical-Fractile Atlas**](chapters/Ch02_Appendix_444_Rational_Critical_Fractal_Clocks.md) — Exactly **444** verified single-variable rational expressions across 6 mathematical families ($6 \times 74 = 444$), complete with reduced mixed forms, holes, poles, origin tangent lines $T_0(x)$, calibrated $M : kM$ clocks, fine ticks, critical fractiles $F^* / z^*$, unrolling lines $\operatorname{Re}(w)$, and fixed points.
- [**Machine-Readable CSV Dataset (`444` Clocks)**](data/SVH_444_Rational_Argand_Clocks.csv) — Clean RFC 4180 table of all 444 verified rational clocks (`CLK-001` – `CLK-444`).

---

## Visual Figure Index (10 Reproducible Vector SVGs)

All ten vector diagrams are generated from exact equations by [`scripts/generate_figures.rb`](scripts/generate_figures.rb) and [`scripts/generate_appendix_444.rb`](scripts/generate_appendix_444.rb) with explicit light-canvas backgrounds for crisp viewing in both GitHub Light Mode and GitHub Dark Mode:

| Figure | File | Core Concept Illustrated |
| :---: | :--- | :--- |
| **1.1** | [`figures/fig_01_qx_basic_fractions_and_cartesian_tangents.svg`](figures/fig_01_qx_basic_fractions_and_cartesian_tangents.svg) | Basic fraction bridge + factoring $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ with dual Euclidean GCD locks ($2(x-5)$, $4(x+1)$) alongside $g(x) = 1 + \frac{2}{x+1}$ and three exact Cartesian tangent lines ($T_0, T_1, T_3$) |
| **1.2** | [`figures/fig_02_qx_adjusted_12_60_argand_clock.svg`](figures/fig_02_qx_adjusted_12_60_argand_clock.svg) | Custom-calibrated **$12 : 60$ Argand clock** ($k = 5$, $72$ outer sixth-ticks at $5^\circ$, $60$ inner $1:5$ units at $6^\circ$) laying out $(x,\; g(x),\; 5g(x),\; g'(x))$ with explicit rim tangent lines and the $\sqrt{2}$ isometric ring |
| **1.3** | [`figures/fig_03_qx_mobius_circles_and_tangents_on_phi.svg`](figures/fig_03_qx_mobius_circles_and_tangents_on_phi.svg) | Concentric Möbius circle images for $g(z)$ ($\lvert z \rvert = 1$ unrolling into $\operatorname{Re}(w) = 2$, orbit into $\sqrt{3}$) and Apollonius circles $\left\lvert \frac{z+3}{z+1} \right\rvert = k$, both displaying orthogonal circle tangent lines |
| **1.4** | [`figures/fig_04_rx_classic_12_72_tangents_and_clock.svg`](figures/fig_04_rx_classic_12_72_tangents_and_clock.svg) | Classic reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6} \to f(x) = 1 + \frac{1}{x+2}$: three exact Cartesian tangent lines ($T_{-1}, T_0, T_2$) paired with its $12 : 72$ (48-tick) Argand clock and rim tangents |
| **1.5** | [`figures/fig_05_newsvendor_tangents_and_argand_circle.svg`](figures/fig_05_newsvendor_tangents_and_argand_circle.svg) | Newsvendor critical fractile $\phi(x) = \frac{x}{x+1} = \frac{3 - g(x)}{2}$: three exact Cartesian tangent lines ($x = 0, 1, 3$) paired with its $12 : 72$ Argand circle, rim tangents, Normal $z^*$, and reciprocal mirror symmetry |
| **1.6** | [`figures/fig_06_universal_any_rational_fraction_circles.svg`](figures/fig_06_universal_any_rational_fraction_circles.svg) | Universal proof for **any** rational fraction $f(z) = \frac{az+b}{cz+d}$: Apollonius ratio circles with rim tangent, pole-to-asymptote inversion with $-2\theta$ tangent spin, and $1 : k$ conjugacy |
| **1.7** | [`figures/fig_07_mobius_circles_and_fractal_bridge.svg`](figures/fig_07_mobius_circles_and_fractal_bridge.svg) | Concentric Möbius images of $f(z)$ alongside the 400-circle 6-fold fractal ($D = \frac{\ln 7}{\ln 3} \approx 1.7712$) seated inside the $12 : 72$ clock and perturbed degree-2 Julia maps $R_\varepsilon, Q_\varepsilon$ |
| **2.1** | [`figures/fig_08_six_family_argand_clock_gallery.svg`](figures/fig_08_six_family_argand_clock_gallery.svg) | Six-family showcase of calibrated fractional Argand clocks (`CLK-001`, `CLK-075`, `CLK-149`, `CLK-223`, `CLK-297`, `CLK-371`) with adjusted ticks, holes, and rim tangents |
| **2.2** | [`figures/fig_09_six_family_cartesian_tangent_gallery.svg`](figures/fig_09_six_family_cartesian_tangent_gallery.svg) | Paired Cartesian hyperbolas and exact origin tangent lines $T_0(x)$ across all six families |
| **2.3** | [`figures/fig_10_444_critical_fractile_atlas_distribution.svg`](figures/fig_10_444_critical_fractile_atlas_distribution.svg) | Quantitative atlas plotting all **444** verified clocks along the Normal quantile curve $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ and their calibrated outer tick-count distribution |

---

## Repository Structure

```text
06_SVH_GitHub_Textbook/
├── README.md
├── LICENSE.md
├── GITHUB_PUSH_GUIDE.md
├── .gitignore
├── chapters/
│   ├── Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md
│   └── Ch02_Appendix_444_Rational_Critical_Fractal_Clocks.md
├── data/
│   └── SVH_444_Rational_Argand_Clocks.csv
├── figures/
│   ├── fig_01_qx_basic_fractions_and_cartesian_tangents.svg
│   ├── fig_02_qx_adjusted_12_60_argand_clock.svg
│   ├── fig_03_qx_mobius_circles_and_tangents_on_phi.svg
│   ├── fig_04_rx_classic_12_72_tangents_and_clock.svg
│   ├── fig_05_newsvendor_tangents_and_argand_circle.svg
│   ├── fig_06_universal_any_rational_fraction_circles.svg
│   ├── fig_07_mobius_circles_and_fractal_bridge.svg
│   ├── fig_08_six_family_argand_clock_gallery.svg
│   ├── fig_09_six_family_cartesian_tangent_gallery.svg
│   └── fig_10_444_critical_fractile_atlas_distribution.svg
└── scripts/
    ├── generate_figures.rb
    ├── generate_appendix_444.rb
    └── audit_repo.rb
```

---

## Reproducing All 444 Clocks, Figures & Audits

Zero external gems or packages are required on macOS:

```zsh
/usr/bin/ruby scripts/generate_figures.rb
/usr/bin/ruby scripts/generate_appendix_444.rb
/usr/bin/ruby scripts/audit_repo.rb
```

---

## Notation & Legal Notice

- The extended complex plane is denoted exclusively by capital Phi ($\Phi = \mathbb{C} \cup \{\infty\}$); the standard Normal CDF is denoted $\Phi_{\text{norm}}$.
- Complex numbers are framed geometrically as fractal vectors or endpoints of rotation vectors anchored at the origin.
- Non-factorial exclamation marks are omitted throughout prose and figure labels.
- See [`LICENSE.md`](LICENSE.md) for 17 U.S.C. § 102(b) public-commons attribution and SVH prose/diagram copyright terms.
