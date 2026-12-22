# SVH Unified Textbook — Direct Proportionality & The Argand Circle on $\Phi$

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)

This GitHub-native textbook repository opens with **Chapter 1**, built directly upon *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*. It starts from high-school rational fractions and develops a unified geometric bridge linking **direct proportionality**, **Cartesian curves with exact tangent lines**, the **$12:72$ dual-scale Argand circle**, **Newsvendor critical fractiles ("fractal $z$'s")**, **Apollonius's theorem for any rational fraction**, and **complex-plane fractals on $\Phi = \mathbb{C} \cup \{\infty\}$**.

---

## Read Chapter 1

- [**Chapter 1 — Fractions, Direct Proportionality, and the Argand Circle on $\Phi$**](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md)

---

## Visual Figure Index (Reproducible Vector SVGs)

All five diagrams are generated mathematically from first principles by [`scripts/generate_figures.rb`](scripts/generate_figures.rb) with explicit light-canvas backgrounds for crisp viewing in both GitHub Light Mode and GitHub Dark Mode:

| Figure | File | Core Concept Illustrated |
| :---: | :--- | :--- |
| **1.1** | [`figures/fig_01_fractions_quadratics_and_cartesian_tangent.svg`](figures/fig_01_fractions_quadratics_and_cartesian_tangent.svg) | Auxiliary quadratic checks ($x^2 - 5x - 14$, $x^2 - x - 6$), Euclidean GCD lock $4(x + 2)$, hyperbola $f(x) = 1 + \frac{1}{x+2}$, removable hole $(3, 1.2)$, and secant-to-tangent line $y = 1.5 - 0.25x$ at $(0, 1.5)$ |
| **1.2** | [`figures/fig_02_dual_scale_argand_circle_x_fx_fprime.svg`](figures/fig_02_dual_scale_argand_circle_x_fx_fprime.svg) | Complete 48-tick $12:72$ directly proportional Argand circle ($n_{\text{inner}} = 6 \cdot h_{\text{outer}}$) displaying $(x,\; f(x),\; f'(x))$ on every spoke and the 3 derivative zones |
| **1.3** | [`figures/fig_03_newsvendor_function_tangent_and_argand.svg`](figures/fig_03_newsvendor_function_tangent_and_argand.svg) | Two-panel Newsvendor critical fractile $\phi(x) = \frac{x}{x+1}$: exact Cartesian tangent lines ($x = 0, 1, 3$) paired with the $12:72$ Argand wheel carrying Normal $z^*$, $\phi'(x)$, and reciprocal mirror symmetry |
| **1.4** | [`figures/fig_04_apollonius_any_rational_fraction_circles.svg`](figures/fig_04_apollonius_any_rational_fraction_circles.svg) | Three universal proofs showing why **any** rational fraction creates directly proportional Argand circles: Apollonius ratio circles, pole-to-asymptote inversion with $-2\theta$ tangent spin, and $1:k$ conjugacy |
| **1.5** | [`figures/fig_05_mobius_concentric_circles_and_fractal_bridge.svg`](figures/fig_05_mobius_concentric_circles_and_fractal_bridge.svg) | Exact $w$-plane Möbius images of $\lvert z \rvert = 1, 2, 3, 6, 12$ (with $\lvert z \rvert = 2$ unrolling to $\operatorname{Re}(w) = 1.25$) alongside the 400-circle 6-fold fractal ($D = \frac{\ln 7}{\ln 3} \approx 1.7712$) seated inside the $12:72$ clock |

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
│   ├── fig_01_fractions_quadratics_and_cartesian_tangent.svg
│   ├── fig_02_dual_scale_argand_circle_x_fx_fprime.svg
│   ├── fig_03_newsvendor_function_tangent_and_argand.svg
│   ├── fig_04_apollonius_any_rational_fraction_circles.svg
│   └── fig_05_mobius_concentric_circles_and_fractal_bridge.svg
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
