# Visual Animation and 3D Calibration of Argand Clocks in Real Time for All Rational Expressions With Single Variable

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Interactive 3D Observatory:** [`SVH_3D_Argand_Clock_Harmonics_360.html`](SVH_3D_Argand_Clock_Harmonics_360.html)  
**Illustrated User & Math Guidebook (With 6 Live 3D Studio Captures):** [`GUIDE_3D_Argand_Clock_Harmonics_360.md`](GUIDE_3D_Argand_Clock_Harmonics_360.md)  
**Theoretical Foundations:** *Perplexity Side Quests III: The Sixth Harmonic of the Argand Clock* (generalized across all integer harmonics $H = 1, 2, \dots, 360$, including all 72 primes $p \le 360$ and all 24 divisors of 360) unified with the **SVH 4,444-Clock Rational Textbook** (`Ch01`, `Ch02`, `GUIDE_Reading_Argand_Clock_Tables.md`, `study_guides/`, and `SVH_4444_Rational_Argand_Clocks.csv`).

![3D Harmonic Argand Clock — Top Dial and Underneath Conjugate Dial Studio Overview](screenshots/img_00_3d_isometric_harmonic_clock.png)

---

## 1. Overview & Zero-Dependency Local Launch

`SVH_3D_Argand_Clock_Harmonics_360.html` is a self-contained, zero-CDN real-time 3D interactive studio (HTML5 Canvas 3D + exact integer rational arithmetic) that runs directly from local disk (`file://`) or any static server with both **Obsidian Iridescent Dark** and **Porcelain Opal Light** themes, live camera orbit/zoom/pan, speed levers (`-100%` to `+300%`), and Hi-Res PNG snapshot capture.

### Five Synchronized 3D Observatory Modes (Keys `1`–`5`)

| Mode | Focus | Live Real-Time Geometry & Telemetry |
| :---: | :--- | :--- |
| **1** | **3D Harmonic Argand Clock ($1/1 \dots 1/360$)** | Full 360° Master Harmonic Bezel, dual-scale `M : kM` rings, recursive tangential circle packing ($r_H = \frac{\sin(\pi/H)}{1 + \sin(\pi/H)}$), Lobe $L_H$ vs. Seam $S_H$ rays, coprime/prime fraction highlights, floating 3D cosine wave crown $T_H(\theta) = \cos(H\theta)$, twin $H\times$ geared harmonic sub-dials, and orthogonal **Bezel-Barrier Tangents** at 90°. |
| **2** | **360° Circle of Harmonies Tower** | Vertical cylindrical spectrum stacking all 360 integer harmonics $H = 1 \dots 360$, highlighting all **24 divisors of 360** as exact cyan resonance rings and all **72 prime harmonics $p \le 360$** along a golden prime-fraction helix. |
| **3** | **Extended Plane $\Phi$ & Möbius / Apollonius** | Two-tier 3D lift of $g(z) = \frac{az + b}{cz + d}$ on $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$, mapping concentric circles $\lvert z \rvert = R$ onto $w$-plane Möbius circles, unrolling $\lvert z \rvert = \lvert p \rvert$ into the exact vertical line $\mathrm{Re}(w) = A - \frac{K}{2p}$, spinning the $-2\theta$ derivative vector along the Isometric Ring $R_{\text{iso}} = \sqrt{\lvert K \rvert}$, and triggering degree-2 rational Julia clouds whenever $\varepsilon \neq 0$. |
| **4** | **Hypergeometric Series & Roots-of-Unity Filter** | Live bridge into [**Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md): expands degree-1 reduced Möbius maps via $`g(x) = g(0) + g'(0)x \cdot {}_1F_0\left(1;\enspace -;\enspace \frac{x}{p}\right)`$ (collapsing to a single $`{}_1F_0`$ iff $a = 0$ or $b = 0$ per Ch. 3 Theorem 3.1, including Newsvendor $\phi(x)$ and Bose–Einstein/Planck $`\mu(t)`$ ), applies the $H$-harmonic roots-of-unity filter keeping strictly $n \equiv H \pmod{2H}$, compares against the reverse index-ratio motive SVH $`{}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\enspace 1, 1;\enspace t\right)`$, and gauges the quantum optical entanglement witness $W_H = \pm q^{-H/2}$. |
| **5** | **Split Calibration Deck** | Side-by-side 3D Harmonic Argand Clock paired with the live Cartesian hyperbola, exact tangent lines $T_0(x)$ and $T_{x_0}(x)$, cobweb staircase, Standard Normal bell curve $\Phi_{\text{norm}}$ ($F^{\ast} / z^{\ast}$), and harmonic moment bar chart $M_L(m)$ vs. $M_S(m)$. |

---

## 2. Generalized Mathematical Laws Implemented in Real Time

### A. Single-Variable Rational Term Sliders & Universal 7-Step Calibration

Sliding integer terms $(a, b, c, d, r)$ constructs any degree-1-reducible rational expression (and awakens genuine degree-2 rational Julia dynamics whenever $\varepsilon \neq 0$) together with its reduced canonical mixed form instantaneously:

$$
R_{\varepsilon}(x) = \frac{(x - r)(ax + b) + \varepsilon}{(x - r)(cx + d)} \enspace\xrightarrow{\enspace\varepsilon = 0\enspace}\enspace g(x) = \frac{ax + b}{cx + d} = A + \frac{K}{x - p},
$$

with exact asymptote $A = a/c$, pole $p = -d/c$, residue $K = (bc - ad)/c^2$, removable hole $(r, g(r))$, origin tangent $T_0(x) = g(0) + g'(0)x$, Isometric Ring $R_{\text{iso}} = \sqrt{\lvert K \rvert}$, unrolling line $\mathrm{Re}(w) = A - \frac{K}{2p}$, fixed-point discriminant $\Delta = (d - a)^2 + 4bc$, automatic **SVH Class `C01`–`C11`** detection, and live `M : kM` tick calibration.

### B. Generalized *Perplexity Side Quests III* Across $H = 1 \dots 360$

For every harmonic integer $H \in \lbrace1, 2, \dots, 360\rbrace$ (reproducing the exact $H = 6$ flagship values $r_6 = 1/3$, $\mathbb{E}\lvert Z_d \rvert^2 \to 3/7$, $\mathbb{E}[Z_d^6] \to 48/637$, and $W_6 = \pm 8$ at $q = 1/2$):

- **First Separating Angular Moment:** All moments $1 \le m \lt H$ vanish identically on both equally weighted Lobe ($L_H$) and Seam ($S_H$) directions; at $m = H$, $M_{L_H}(H) = +1$ and $M_{S_H}(H) = -1$, scored per spoke by $T_H(\theta) = \cos(H\theta)$.
- **Exact Tangential $H$-Lobe Packing ($H \ge 3$):** Setting $s = \sin(\pi / H)$, outer lobe radius is $r_H = \frac{s}{1 + s}$, lobe-center radius is $\rho_H = \frac{1}{1 + s}$, central disk radius is $r_{\text{center}} = \frac{1 - s}{1 + s}$, and recursive moments at depth $d$ obey:

$$
\mathbb{E}\lvert Z_d \rvert^2 = \frac{H}{H + 1} \rho_H^2 \frac{1 - r_H^{2d}}{1 - r_H^2}, \qquad \mathbb{E}[Z_d^H] = \frac{H}{H + 1} \rho_H^H \frac{1 - r_H^{Hd}}{1 - r_H^H}.
$$

- **Prime Fractions & Euler Totient Spectrum:** Every prime harmonic $H = p \le 360$ (72 primes from $2$ through $359$) has $\varphi(p) = p - 1$ irreducible primitive fractions $1/p, 2/p, \dots, (p - 1)/p$ with zero sub-harmonic divisors, generating non-repeating crystalline beats against the 360° master bezel for all $p \ge 7$.

### C. Bridge Into Next Chapter: *How to Build Hypergeometric Series for Every Rational Expression*

Every reduced degree-1 Möbius rational map $g(x) = (ax + b)/(cx + d)$ admits an exact inner geometric/hypergeometric expansion inside its disk of convergence $\lvert x \rvert \lt \lvert p \rvert$ — collapsing to a single $`{}_1F_0`$ iff $a = 0$ (unshifted) or $b = 0$ ($x$-shifted, including Newsvendor $\phi(x)$ and Bose–Einstein/Planck $`\mu(t)`$ ) and splitting canonically as $`g(0) + g'(0)x\cdot {}_1F_0`$ whenever $a, b \neq 0$ (Chapter 3, Theorem 3.1; arbitrary higher-degree multi-pole rational maps decompose via partial fractions into finite linear combinations of pole blocks in Chapter 3, Section 3.4):

$$
g(x) = g(0) + g'(0)\thinspace x \cdot {}_1F_0\left(1;\enspace -;\enspace \frac{x}{p}\right) = g(0) + g'(0)\thinspace x \cdot {}_2F_1\left(1, 1;\enspace 1;\enspace \frac{x}{p}\right),
$$

and passing $g(x)$ through the $H$-harmonic roots-of-unity clock filter extracts the exact lacunary hypergeometric sub-series:

$$
\frac{L_g^{(H)}(x) - S_g^{(H)}(x)}{2} = -\frac{K}{p}\left(\frac{x}{p}\right)^H {}_1F_0\left(1;\enspace -;\enspace \left(\frac{x}{p}\right)^{2H}\right).
$$

---

## 3. Controls & Keyboard Shortcuts

- **Full 360° Over-and-Under Orbit / Zoom / Pan:** Drag freely across all 360° horizontally and vertically (top, side, and underneath conjugate dial), scroll wheel to zoom, `Shift + Drag` to pan, double-click to reset view.
- **Keys `O` / `U` and `360° Spin`:** Snap via shortest arc to **Top Dial** (`+90°`) or **Underneath Conjugate Dial** (`-90°`), or toggle continuous **360° Spin** around both faces.
- **Keys `1`–`5`:** Switch between the five 3D Observatory modes.
- **Keys `[` / `]` and `P`:** Step harmonic $H - 1$ / $H + 1$ or jump straight to the next Prime Harmonic $\le 360$.
- **Keys `Space`, `H`, `T`, `R`:** Play/Pause animation, Hide/Show HUD drawers, Toggle Dark Obsidian / Light Porcelain theme, Reset camera.

---

## Originality & IP Status

Originality & IP Status: 17 U.S.C. § 102(b) Cleared — all mathematical theorems (roots of unity, Möbius maps, Apollonius circles, Padé approximants, and Gauss/generalized hypergeometric series) are uncopyrightable mathematical facts; the interactive 3D calibration code, visual architecture, and SVH exposition are 100% original works of **SVH — Silver Horses**.
