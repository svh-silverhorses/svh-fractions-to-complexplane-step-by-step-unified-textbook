# Illustrated User & Mathematical Guidebook — 3D Real-Time Argand Clock Harmonics (`1/1` to `1/360`) & Rational Calibration Studio

> **Guidebook Scope:** Complete visual tour, step-by-step operating manual, and exact mathematical reference for [`SVH_3D_Argand_Clock_Harmonics_360.html`](SVH_3D_Argand_Clock_Harmonics_360.html) — unifying *Perplexity Side Quests III: The Sixth Harmonic of the Argand Clock* (generalized across every integer harmonic $H = 1 \dots 360$ and all 72 primes $p \le 360$) with the **SVH 4,444-Clock Unified Textbook** and bridging directly into [**Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md).

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Live Studio File:** [`SVH_3D_Argand_Clock_Harmonics_360.html`](SVH_3D_Argand_Clock_Harmonics_360.html) (Zero external CDN dependencies — runs natively offline via `file://` or any local static server)  
> **Companion Textbook Links:** [Repository Home](../README.md) &nbsp;|&nbsp; [Reader's Blueprint Guide](../GUIDE_Reading_Argand_Clock_Tables.md) &nbsp;|&nbsp; [Chapter 1](../chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) &nbsp;|&nbsp; [Chapter 2 Atlas](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) &nbsp;|&nbsp; [Pattern & Max Clocks Study Guide](../study_guides/Pattern_Analysis_and_Maximum_Clocks_Study_Guide.md)  
> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH 3D interactive software, visual captures, unified harmonic generalizations, and exposition; primary historical sources credited in Section 7.

---

## 1. Welcome to the 3D Horological Observatory (3D Isometric Overview)

![Figure 1 — 3D Isometric View of the SVH Real-Time Argand Clock Harmonics Studio at H = 6 (CLK-0001 Classic 12:72 Flagship)](screenshots/img_00_3d_isometric_harmonic_clock.png)

> **Figure 1 (3D Isometric Overview — `Top +36°`):** The flagship classic rational expression $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ (`CLK-0001`, reduced $g(x) = 1 + \frac{1}{x + 2}$) calibrated live on its `12 : 72` Argand clock ($48$ outer ticks, $7.50^\circ$ step) with the floating 3D harmonic wave crown $T_6(\theta) = \cos(6\theta)$, twin $6\times$ geared harmonic sub-dials, the emerald asymptote spoke ($A = 1$), the hollow removable hole $(3,\enspace 6/5)$, the crimson flagship origin spoke (`3/2 : 9` at $45.0^\circ$), and its orthogonal 90° **Bezel-Barrier Tangent**.

Every complex number inside this observatory is framed geometrically as a **fractal vector or the endpoint of a rotation vector anchored at the origin** on the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$. Rather than viewing static textbook diagrams one fraction at a time, you can slide the algebraic terms of **any degree-1-reducible rational expression** (and break factor cancellation with $\varepsilon \neq 0$ to awaken genuine degree-2 Julia maps) and sweep across **all 360 integer harmonics** in real time at 60 FPS, inspecting both the top dial and the conjugate underneath dial through full unclamped 360° spherical rotation.

### Quick 30-Second Workspace Map

| Screen Region | Purpose | Key Controls & Live Readouts |
| :--- | :--- | :--- |
| **Top Bar** | Mode Switching & Live Status | Switch **Modes 1–5** (`Keys 1–5`), monitor live Harmonic pill (`H = 6 · 360°` or gold `PRIME`), SVH Class (`C01`–`C11`), Clock Scale (`12:72 · 48T`), **Porcelain** light theme (`T`), **HUD** cinema hide (`H`), and Hi-Res **PNG** snapshot. |
| **Left Drawer** | Algebraic & Harmonic Sliders | **Rational Terms** tab (`a, b, c, d, r`, live probe `x₀`, Julia perturbation `ε`, 8 layer toggles) · **1..360 Harmonics** tab (`H`, spoke index `p / 2H`, packing depth `d`, squeeze `q`, prime/divisor sweeps) · **4,444 Atlas** tab (20 verified flagship presets across all 11 classes). |
| **Center 3D Stage** | Full 360° Interactive Canvas | Drag to orbit across all 360° horizontally and vertically (over top and underneath), scroll wheel to zoom, `Shift + Drag` to pan, double-click to reset view. |
| **Right Drawer** | Exact Mathematical Telemetry | **Calibration** tab (Universal 7-Step Protocol + $F^{\ast} / z^{\ast}$ + $\mathrm{Re}(w)$ + fixed points) · **Side Quest III** tab (generalized Prop. 1, 2, 3 & quadratic orbit test) · **Hypergeometric** tab (${}_1F_0$, ${}_2F_1$, ${}_3F_2$ filter bridge). |
| **Bottom Bar** | Playback & Full-360° Camera | **Play/Pause** (`Space`), **Speed Lever** (`-100%` reverse to `+300%`), **3D Iso**, **Top Dial** (`O`), **Underneath** (`U`), **Side Wave**, **360° Spin**, **Reset** (`R`), and live attitude pill (`Top +90°` / `Side 0°` / `Under −90°`). |

---

## 2. Dual-Sided 3D Clock Geometry — Top Dial & Underneath Conjugate Dial

A defining feature of the 3D observatory is **unclamped 360° over-and-under spherical camera rotation** paired with dedicated top and underside dial geometry. Clicking **Top Dial (`O`)** and **Underneath (`U`)** — or dragging continuously past the equator (`Side 0°`) or toggling **360° Spin** — lets you inspect both faces of the rational clock with automatic back-to-front painter depth ordering.

### 2A. Top Dial View (`Top +90°`) & Generalized *Perplexity Side Quests III*

![Figure 2 — Top Dial View at +90° Paired With Live Generalized Side Quests III Telemetry](screenshots/img_01_top_dial_harmonic_clock.png)

> **Figure 2 (Top Dial View — `Top +90°`):** Looking straight down along $-Z$ onto the `1/6` clock ($H = 6$). Solid cyan rays mark the six **Lobe directions** $L_6 = \lbrace\zeta_6^j\rbrace$ touching the outer boundary border; dashed gold rays pierce the six **Seam directions** $S_6 = \lbrace\eta_6 \zeta_6^j\rbrace$ where neighboring lobes kiss tangentially inside the boundary border. The right drawer reports exact 9-digit verification of *Perplexity Side Quests III* Tables 1 and 3: $\mathbb{E}\lvert Z_2 \rvert^2 = 0.423280423 \to 3/7$, $\mathbb{E}[Z_2^6] = 0.075353076 \to 48/637$, and optical entanglement witness $W_6 = \pm 8.00$.

For **any integer harmonic $H \in \lbrace1, 2, \dots, 360\rbrace$**, the studio generalizes every proposition of *Perplexity Side Quests III*:

1. **First Separating Angular Moment (Proposition 1 Generalized):** Let $\zeta_H = e^{i 2\pi / H}$ and $\eta_H = e^{i\pi / H}$. With equal weights across the $H$ Lobe directions $L_H = \lbrace\zeta_H^j\rbrace$ and $H$ Seam directions $S_H = \lbrace\eta_H \zeta_H^j\rbrace$, all moments $1 \le m \lt H$ vanish identically:

$$
M_{L_H}(m) = \frac{1}{H}\sum_{j=0}^{H-1} \zeta_H^{jm} = 0, \qquad M_{S_H}(m) = \eta_H^m M_{L_H}(m) = 0 \qquad (1 \le m \lt H).
$$

At the exact harmonic $m = H$, the two sets separate cleanly with opposite signs: $M_{L_H}(H) = +1$ and $M_{S_H}(H) = \eta_H^H = -1$, tested per spoke by $T_H(\theta) = \cos(H\theta)$. The twin floating **$H\times$ Geared Sub-Dials** (`LOBE H× GEAR → +1 UP` and `SEAM H× GEAR → −1 DOWN`) visually demonstrate this multiplication $\theta \mapsto H\theta$ in real time.

2. **Exact Tangential Recursive Circle Packing (Proposition 2 Generalized):** Setting $s = \sin(\pi / H)$ for $H \ge 3$, the outer lobe radius $r_H$, outer center radius $\rho_H$, and inscribed central disk radius $r_{\text{center}}$ obey exact trigonometric closure:

$$
r_H = \frac{s}{1 + s}, \qquad \rho_H = \frac{1}{1 + s}, \qquad r_{\text{center}} = \frac{1 - s}{1 + s}.
$$

At $H = 6$, $\sin(\pi/6) = 1/2$ yields the unique hexagonal kissing equilibrium $r_6 = r_{\text{center}} = 1/3$ and $\rho_6 = 2/3$. Across every depth $d \in \lbrace1, 2, 3, 4\rbrace$, the exact radial second moment and $H$-th complex moment satisfy:

$$
\mathbb{E}\lvert Z_d \rvert^2 = \frac{H}{H + 1}\thinspace\rho_H^2\thinspace\frac{1 - r_H^{2d}}{1 - r_H^2}, \qquad \mathbb{E}[Z_d^H] = \frac{H}{H + 1}\thinspace\rho_H^H\thinspace\frac{1 - r_H^{Hd}}{1 - r_H^H}.
$$

### 2B. Underneath Conjugate Dial View (`Under −90°`)

![Figure 3 — Underneath Conjugate Dial View at −90° Showing Mirror Orientation and Back-Face Seam Engraving](screenshots/img_02_underneath_conjugate_dial.png)

> **Figure 3 (Underneath Conjugate Dial — `Under −90°`):** Pitching seamlessly beneath the equator to $-90^\circ$ reveals the violet-gold **Underneath Conjugate Dial**. Viewed from below, clockwise top-dial rotations appear counterclockwise — geometrically embodying complex conjugation $\bar{u} = e^{-i\theta}$ and the negative-asymptote counterclockwise mirror wraps of Class 09 (`Vol_09`). The top harmonic wave crown glows behind the translucent crystal face while Plane $\Phi$ ($R_{\text{iso}} = 1.00$) sits cleanly in the foreground.

When $\sin(\text{pitch}) \lt 0$, the rendering engine automatically reverses its 3D layer order and illuminates:
- The **3D Bezel Wall & Vertical Center Axle Spindle**, linking the top cyan pearl hub ($z = +0.07$) to the underneath violet pearl hub ($z = -0.08$).
- **Back-Face Conjugate Engraving** ($z = -0.055$): iridescent violet outer boundary border, dashed gold inner proportional ring, golden underside seam contact pearls, and a conjugate mirror reflection of the harmonic wave.
- **Unobstructed Conjugate Orientation Badge:** Displays the live underneath conjugate readout ($\bar{u} = e^{-i\theta}$, $H = 6$) alongside the violet `Under −90°` attitude pill in the bottom bar.

---

## 3. Completing the Full Circle of Harmonies (`H = 1 .. 360`) & All 72 Prime Fractions

![Figure 4 — Mode 2: 360° Circle of Harmonies Tower Highlighting Prime Harmonic H = 7 (1/7) Among All 24 Divisors of 360 and All 72 Primes](screenshots/img_03_360_harmony_tower.png)

> **Figure 4 (Mode 2 — 360° Circle of Harmonies Tower):** Stacking every integer harmonic from $H = 1$ at the base up to $H = 360$ at the crown reveals the complete arithmetic architecture of the circle. The **24 divisors of 360** glow as exact cyan resonance rings (`1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 18, 20, 24, 30, 36, 40, 45, 60, 72, 90, 120, 180, 360`), while all **72 prime harmonics $p \le 360$** (`2` through `359`) ascend along a shimmering golden spiral beacon. Here **Prime `1/7`** is selected: its $51.4286^\circ$ lobe step creates an incommensurate prime beat against the 360° bezel, and all $\varphi(7) = 6$ nonzero fractions (`1/7, 2/7, 3/7, 4/7, 5/7, 6/7`) are irreducible primitive generators.

### How to Explore All Harmonics & Prime Fractions

1. Open the left drawer's **1..360 Harmonics** tab (or press `Mode 2` / Key `2`).
2. Slide **Harmonic Integer H** continuously from `1` (`1/1`) to `360` (`1/360`, exact $1^\circ$ resolution), or step by one with `[` and `]`.
3. Press **`Next Prime →`** (`Key P`) or **`← Prev Prime`** to hop exclusively across all **72 prime harmonics** (`2, 3, 5, 7, 11, 13, ..., 257, ..., 359`), where Euler's totient reaches its maximal irreducible density $\varphi(p) = p - 1$ with zero composite sub-harmonic collapse.
4. Use the automated animators — **Sweep 1→360**, **Sweep Primes**, and **Divisors of 360** — to watch the active horizontal resonance slice glide smoothly up the 3D harmonic tower (and watch the Mode 1 clock morph live from a 1-lobe monopole through the $H = 6$ hexagonal crystal up to the 360-bead full-circle necklace).
5. Slide **Selected Fraction Spoke (`p / 2H`)** to inspect any individual Lobe fraction ($m/H$, $\cos(H\theta) = +1$) or Seam fraction ($(2m-1)/(2H)$, $\cos(H\theta) = -1$), together with the Section 6 quadratic iteration test $z_{n+1} = z_n^2 + c$ at conventional Argand coordinate $c = i e^{-i\theta}$ (distinguishing antipodal seams such as 3 o'clock $+1$, which escapes $0, 1, 2, 5, 26, \dots$, from 9 o'clock $-1$, which stays bounded in the 2-cycle $0, -1, 0, -1, \dots$).

---

## 4. Sliding Rational Terms, 4,444-Clock Atlas & Extended Plane $\Phi$

![Figure 5 — Mode 3: Extended Plane Phi Two-Tier Lift With Concentric Mobius Circles, Unrolling Line Re(w) = 5/4, Isometric Derivative Spin, and Verified 4,444 Atlas Drawer](screenshots/img_04_plane_phi_mobius_apollonius.png)

> **Figure 5 (Mode 3 — Extended Plane $\Phi$ & Möbius / Apollonius Calibration):** Lifting $g(z) = \frac{az + b}{cz + d} = A + \frac{K}{z - p}$ from the lower input $z$-plane ($z_{\text{in}} = -0.55$) onto the upper output $w$-plane ($z_{\text{out}} = +0.55$) on $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$. The crimson input circle $\lvert z \rvert = \lvert p \rvert$ pierces the pole $p = -2$ and unrolls into the exact vertical straight line $\mathrm{Re}(w) = A - \frac{K}{2p} = 5/4$. Meanwhile, a golden orb orbits the pole-centered Isometric Ring ($R_{\text{iso}} = \sqrt{\lvert K \rvert}$) carrying the violet tangent derivative vector spinning backward at $-2\theta$. The left drawer gives one-click access to 20 flagship clocks spanning all 11 textbook classifications (`C01`–`C11`).

### Live Algebraic-to-Clock Coupling Rules

As you drag the five rational-expression sliders (`a`, `b`, `c`, `d`, and removable hole `r`), the engine executes the exact **Universal 7-Step Calibration Protocol** from Chapter 1 and `scripts/generate_appendix_4444.rb` on every frame:

$$
R_{\varepsilon}(x) = \frac{(x - r)(ax + b) + \varepsilon}{(x - r)(cx + d)} = \frac{a x^2 + (b - ar)x - br + \varepsilon}{c x^2 + (d - cr)x - dr} \enspace\xrightarrow{\enspace\varepsilon = 0\enspace}\enspace g(x) = A + \frac{K}{x - p},
$$

where $A = a/c$, $p = -d/c$, $K = (bc - ad)/c^2$, $g(0) = b/d$, $g'(0) = (ad - bc)/d^2$, and $g''(0) = -2c(ad - bc)/d^3$:

- **Sync H ← k Toggle:** Turn `Sync H ← k: ON` so sliding the rational terms automatically updates the harmonic order $H$ from the calibrated direct-proportionality multiplier $k$ (for instance, `CLK-0001` snaps straight to $H = 6$ while `CLK-0002` snaps straight to $H = 5$).
- **Hole Slide `r + 1`:** Steps the removable factor $(x - r)$ upward along the Chapter 2 **harmonic hole-sliding staircase** while keeping the reduced curve $g(x)$, origin tangent $T_0(x)$, unrolling line $\mathrm{Re}(w)$, and fixed points strictly invariant.
- **Awakening Degree-2 Rational Julia Fractals ($\varepsilon \neq 0$):** Slide `Perturb Re(ε)` / `Im(ε)` (or click **`Julia ε = −6.25 + 0.75i`**) to break $(z - r)$ factor cancellation, awakening both poles simultaneously and generating a live 3D degree-2 rational Julia filament cloud between the $z$- and $w$-planes on $\Phi$.
- **Mode 5 — Split Calibration Deck (`Key 5`):** Pairs the live 3D Argand Clock on the left with the real-time Cartesian hyperbola, exact tangent lines $T_0(x)$ and $T_{x_0}(x)$, cobweb staircase, Standard Normal bell curve $\Phi_{\text{norm}}$ shading $F^{\ast} / z^{\ast}$, and the live harmonic moment bar chart $M_L(m)$ vs. $M_S(m)$ on the right.

---

## 5. Mode 4 — Hypergeometric Series & Roots-of-Unity Filter Lab (Bridge to Next Chapter)

![Figure 6 — Mode 4: 3D Hypergeometric Series and Roots-of-Unity Filter Lab Comparing Rational 1F0/2F1 Expansions With SVH 3F2 and Quantum Optical Witness W_6](screenshots/img_05_hypergeometric_roots_of_unity_filter.png)

> **Figure 6 (Mode 4 — Hypergeometric Series & Roots-of-Unity Filter Lab at $H = 6$):** On the base complex disk, cyan Lobe evaluation roots ($t \zeta_6^j$) and gold Seam roots ($t \eta_6 \zeta_6^j$) filter the power series expansion of both the active rational expression $g(x)$ and the SVH analytic hypergeometric factor $G(t) = {}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\enspace 1, 1;\enspace t\right)$. Tall glowing violet stems mark the **exact surviving exponents $n \equiv 6 \pmod{12}$** ($n = 6, 18, 30, \dots$), green stems mark $L = S$ agreements ($n = 0, 12, \dots$), and the twin right-hand pillars gauge the quantum optical entanglement witness $W_6(L) = +8.00$ vs. $W_6(S) = -8.00$ against the Hillery–Zubairy separability bound $\lvert W \rvert \le 1$.

### Leading Directly Into Chapter 3: *"How to Build Hypergeometric Series for Every Rational Expression"*

The right-hand **Hypergeometric** tab exposes the exact algebraic bridge connecting every degree-1-reducible rational expression in Chapters 1 and 2 — and arbitrary higher-degree rational functions via partial fractions — into generalized hypergeometric building blocks ${}_pF_q$:

1. **Degree-1 Rational Functions & the Theorem 3.1 Single-Term Dichotomy:** Inside its disk of convergence $\lvert x \rvert \lt \lvert p \rvert$, every reduced degree-1 Möbius map $g(x) = \frac{ax + b}{cx + d} = A + \frac{K}{x - p}$ expands with zero approximation error as:

$$
g(x) = g(0) + g'(0)\thinspace x \cdot {}_1F_0\left(1;\enspace -;\enspace \frac{x}{p}\right) = g(0) + g'(0)\thinspace x \cdot {}_2F_1\left(1, 1;\enspace 1;\enspace \frac{x}{p}\right) = \sum_{n=0}^{\infty} b_n x^n,
$$

with $b_0 = g(0)$ and $b_n = -K / p^{n+1}$ for every $n \ge 1$ — collapsing to a single ${}_1F_0$ series **if and only if** $a = 0$ (unshifted, Class 08) or $b = 0$ ($x$-shifted, Class 02, including Newsvendor $\phi(x) = \frac{x}{x + 1}$ and Bose–Einstein/Planck $\mu(t) = \frac{t}{1 - t}$), and splitting canonically as constant + shifted ${}_1F_0$ whenever $a, b \neq 0$.

2. **Higher-Degree Partial Fractions & Generalized Poles:** Any higher-degree rational function $P(x)/Q(x) \in \mathbb{C}(x)$ decomposes via Euclidean polynomial division and partial fractions into a polynomial plus a finite linear combination of pole terms $`\frac{K_{j,k}}{(x - p_j)^k}`$ inside the nearest-pole disk $`\lvert x \rvert \lt \min_j \lvert p_j \rvert`$ (collapsing into a single $`{}_{d+1}F_d`$ strictly in the repeated single-pole case $P(u)/(1 - u)^m$ with $\deg P \lt m$, $P(0) \neq 0$, and index roots $`\alpha_j \notin \mathbb{Z}_{\le 0}`$ ), where every pole of multiplicity $m$ is itself an exact hypergeometric series via rising Pochhammer symbols $(m)_n = m(m+1)\cdots(m+n-1)$:

$$
\frac{1}{(1 - x/p)^m} = \sum_{n=0}^{\infty} \frac{(m)_n}{n!}\left(\frac{x}{p}\right)^n = {}_1F_0\left(m;\enspace -;\enspace \frac{x}{p}\right) = {}_2F_1\left(m, 1;\enspace 1;\enspace \frac{x}{p}\right).
$$

3. **$H$-Harmonic Clock Filtering Into Lacunary Hypergeometric Series:** Averaging any series $F(t) = \sum b_n t^n$ across the $H$ Lobe directions vs. $H$ Seam directions and taking half the difference extracts strictly the arithmetic progression $n \equiv H \pmod{2H}$:

$$
\frac{L_g^{(H)}(x) - S_g^{(H)}(x)}{2} = -\frac{K}{p}\left(\frac{x}{p}\right)^H {}_1F_0\left(1;\enspace -;\enspace \left(\frac{x}{p}\right)^{2H}\right).
$$

Evaluating the SVH analytic factor $G(t) = {}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\enspace 1, 1;\enspace t\right)$ at $t = 1/2$ and $H = 6$ reproduces all 9 digits of *Perplexity Side Quests III* Table 2 live in the studio (`L = 1.012807206`, `S = 0.987582755`, `Δ = 0.012612225`) — setting the stage for Chapter 3's systematic recipe for constructing hypergeometric representations of arbitrary rational expressions.

---

## 6. Complete Keyboard Shortcuts & Local Workflow Reference

| Shortcut / Action | Function |
| :--- | :--- |
| **Keys `1` – `5`** | Switch between the 5 synchronized 3D Observatory modes |
| **Key `O` / `Top Dial`** | Snap smoothly via shortest arc to Top-Down Argand Dial (`Top +90°`) |
| **Key `U` / `Underneath`** | Snap smoothly via shortest arc to Underneath Conjugate Dial (`Under −90°`) |
| **Button `360° Spin`** | Continuous hands-free over-and-under 360° spherical tumble around both faces |
| **Drag / Wheel / `Shift+Drag`** | Unclamped full 360° orbit (horizontal + vertical) / Zoom / Pan (`Double-Click` or `R` to reset) |
| **Keys `[` / `]` and `P`** | Step harmonic $H - 1$ / $H + 1$, or jump immediately to the next Prime Harmonic $\le 360$ |
| **Keys `Space`, `T`, `H`** | Play/Pause animation · Toggle **Obsidian Dark** / **Porcelain Light** · Hide/Show HUD drawers |
| **Button `PNG`** | Export a Hi-Res PNG snapshot of the current 3D calibration view |

---

## 7. Primary Sources & Attribution (17 U.S.C. § 102(b))

Under 17 U.S.C. § 102(b), roots-of-unity filters, Möbius transformations, Apollonius circles, Padé rational approximants, Euler's totient function, generalized hypergeometric series ${}_pF_q$, and two-mode squeezed-state separability bounds are uncopyrightable mathematical facts. All 3D interactive software, generalized harmonic derivations up to $H = 360$, screenshots, and guidebook exposition are 100% original works of **SVH — Silver Horses**. Primary historical and scientific references credited:

- **Euclid of Alexandria**, *Elements*, Books V & VII (c. 300 BCE) — Direct proportionality and Euclidean GCD.
- **Apollonius of Perga**, *Plane Loci* (c. 200 BCE) — Ratio circles $\lvert z - z_1 \rvert / \lvert z - z_2 \rvert = k$.
- **Leonhard Euler** (1748) & **Carl Friedrich Gauss** (1812) — Roots of unity, totient $\varphi(n)$, and the Gauss hypergeometric series ${}_2F_1(a, b; c; z)$.
- **Augustin-Louis Cauchy** (1823), **Arthur Cayley** (1846), **August Ferdinand Möbius** (1855), and **Henri Padé** (1892) — Limit derivatives, conformal circle maps on $\Phi$, and `[1/1]` Padé rational approximants to $e^x$.
- **Gotthold Eisenstein** (1844) — Hexagonal ring $\mathbb{Z}[\omega]$ and primitive sixth roots of unity.
- **Gaston Julia** (1918) & **Pierre Fatou** (1919) — Degree $d \ge 2$ rational iteration on $\Phi$.
- **Mark Hillery & M. Suhail Zubairy** (2006), *Phys. Rev. Lett.* **96**, 050503 (arXiv:quant-ph/0507168) — Higher-order entanglement separability bound $\lvert W_k \rvert \le 1$.
- **NIST Digital Library of Mathematical Functions (DLMF)**, Chapter 16 — Generalized hypergeometric functions ${}_pF_q$.
