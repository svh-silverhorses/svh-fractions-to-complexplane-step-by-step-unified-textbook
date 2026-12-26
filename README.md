# SVH Unified Textbook — From Basic Fractions to Calibrated Argand Clocks on $\Phi$

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25589062.svg)](https://doi.org/10.5281/zenodo.25589062)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE.md)

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)

This GitHub-native textbook repository opens with **Chapter 1** (built directly upon *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to Φ*), expands in **Chapter 2 & Appendix Volumes 01–11** into an illustrated teaching tour and machine-verified catalog of **4,444 distinct degree-1-reducible single-variable rational expressions** (`CLK-0001` through `CLK-4444`, organized as $11 \times 404 = 4{,}444$), and culminates in **Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**, sprinkling **29 custom vector SVG diagrams** and **rotating teaching commentaries** on tangent lines, derivatives, Euler's number $e$, hypergeometric series, actual function graphs, concavity, calibrated Argand clocks, and degree-2 fractals throughout.

---

## Start Here — How to Read the Argand Clock Constructions, Tables & Categorizations

New to the 4,444-clock tables or the 11 rational classifications? Read the visual blueprint below first, or open the complete step-by-step field manual in [**`GUIDE_Reading_Argand_Clock_Tables.md`**](GUIDE_Reading_Argand_Clock_Tables.md) (also placed at the top of Chapter 2 and every Appendix Volume).

![Reader's Blueprint — How to decode every column of the 4,444 Argand clock tables and all 11 rational classifications](figures/fig_00_how_to_read_argand_clock_tables.svg)

| Reading Layer | Table Columns | What to Read in 5 Seconds |
| :--- | :--- | :--- |
| **1. Algebra & Singularities** | `ID`, `R(x)`, `g(x)`, `Hole (r, y)`, `Pole` | Cancel $(x - r)$ to read mixed form $g(x) = A + \frac{K}{x - p}$: horizontal asymptote $A$, residue $K$, hollow hole $(r, y)$, and vertical pole wall $p$. |
| **2. Origin Tangent Calculus** | `Origin Tangent T₀(x)` | Straight line $y = g(0) + g'(0)x$ kissing the curve at $x = 0$ — read the y-intercept $g(0)$ and slope $g'(0)$ directly. |
| **3. Argand Clock Construction** | `Clock (M:kM)`, `Ticks`, `Spoke` | Outer ring $M$ (12 or 24) locked to inner ring $kM$ ($n_{\text{inner}} = k \cdot h_{\text{outer}}$); fine tick step $360^\circ / T$; origin spoke `h : k·h` at clockwise angle $(360^\circ/M)\cdot g(0) \bmod 360^\circ$. |
| **4. Fractiles, Plane $\Phi$ & Categorizations** | `F*/z*`, `Line Re(w)`, `Fixed Points`, `C01–C11` | Critical fractile $F^{\ast}$ and Normal $z^{\ast}$, vertical line $\mathrm{Re}(w)$ where $\lvert z \rvert = \lvert p \rvert$ unrolls on $\Phi$, fixed points of $g(z) = z$, and 11 classifications (`C01–C04` floors/ceilings, `C05–C07` mirror/Euler $e$/fractional, `C08–C09` zero/negative, `C10–C11` cobwebs/involutions). |

> **Full Reader's Manual & CSV Crosswalk:** [**`GUIDE_Reading_Argand_Clock_Tables.md`**](GUIDE_Reading_Argand_Clock_Tables.md)

---

## Chapters, 11 Modular Appendix Volumes & Master CSV

- [**Companion Research Paper & 60fps Animations — One Red Dot Seen by Nine Theories (`svh-nine-theories-multi-century-lineages`)**](https://github.com/svh-silverhorses/svh-nine-theories-multi-century-lineages) — Dedicated companion repository (Zenodo DOI [`10.5281/zenodo.25640972`](https://doi.org/10.5281/zenodo.25640972) · [Typeset PDF](https://github.com/svh-silverhorses/svh-nine-theories-multi-century-lineages/blob/main/SVH_Nine_Theories_Multi_Century_Lineages.pdf) · [`amsart` LaTeX](https://github.com/svh-silverhorses/svh-nine-theories-multi-century-lineages/blob/main/SVH_Nine_Theories_Multi_Century_Lineages.tex) · [27-Panel Ledger](https://github.com/svh-silverhorses/svh-nine-theories-multi-century-lineages/blob/main/SVH_Nine_Theories_27_Panel_Lineage_Ledger.csv) · [Interactive 60fps Studio & 3 MP4 Loops](https://github.com/svh-silverhorses/svh-nine-theories-multi-century-lineages/tree/main/animations)) tracing this textbook's rational Argand clocks, Vieta reciprocity (`411 yrs`), Euler's $\zeta(4)$ spine (`292 yrs`), and Simpson's filter (`267 yrs`) across three nine-theory progressions into Beal's Conjecture, Rank-3 Motives, and the Riemann Critical Line.
- [**Research Paper — Euler's ζ(4) Fifth-Power Enumeration of Rational Argand Clocks (`Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/`)**](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/README.md) — Standalone research paper ([Full Markdown](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks.md) · [Typeset PDF](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks.pdf) · [`amsart` LaTeX](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks.tex) · [Source Tarball](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/SVH_Euler_Zeta4_Argand_Clocks_Paper_Source.tar.gz) · [Ruby Verifier](Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks/verify_zeta4_enumeration.rb)) proving exact Möbius-inverted $\zeta(4)$ fifth-power scaling through $B = 100$ (`149,165,935,120` clocks), the $\zeta(2) \to \zeta(3) \to \zeta(4) \to \zeta(2d+2)$ Riemann-zeta spine, the $2$-adic parity oscillation mechanism, the four-rung cardinality ladder ($\aleph_0 \to \mathfrak{c} = 2^{\aleph_0}$), Lean 4 kernel verification (`AtlasAndTextbookLaws.lean`, `0 sorryAx`), and Zenodo open-access DOI archival.
- [**Reader's Guide — How to Read the Argand Clock Constructions, Tables & 11 Categorizations**](GUIDE_Reading_Argand_Clock_Tables.md) — Visual blueprint (`fig_00`), 60-second worked row walkthrough, 12-column dictionary + CSV crosswalk, 4-step hand-sketching instructions, and 11-class decision compass.
- [**Fun Analysis & Study Guide — Hidden Sequence Patterns & Theoretical Maximum Clocks (`study_guides/`)**](study_guides/Pattern_Analysis_and_Maximum_Clocks_Study_Guide.md) — Empirical data hunt across all 4,444 clocks (564-to-4,444 hole-sliding harmonic staircases, real/elliptic/parabolic regimes, Eisenstein 6th roots of unity, 3 ultra-rare 288-tick giants, record-breakers) plus the theoretical maximum proof from Euler's $\zeta(4) = \pi^4/90$ finite boxes through $\aleph_0$ and Cantor's continuum $\mathfrak{c} = 2^{\aleph_0}$ (`fig_22` & `fig_23`).
- [**Chapter 1 — From Basic Fractions to Calibrated Argand Clocks on Φ**](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) — Basic arithmetic fractions, full worked derivation for $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ ($12 : 60$ clock, 72 outer sixth-ticks), universal 7-step rational-to-clock protocol, classic $12 : 72$ reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$, Newsvendor critical fractiles $\phi(x) = \frac{x}{x + 1} = \frac{3 - g(x)}{2}$, Apollonius ratio circles, and fractals on $\Phi$.
- [**Chapter 2 — Eleven Rational-Function Classifications & The 4,444-Clock Critical-Fractile Atlas**](chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) — Illustrated master tour across all 11 rational classifications with sprinkled function/clock graphics, rotating commentaries (tangent lines, derivatives, Euler's $e$, function graphs, concavity, cobweb orbits, fractals), showcase tables, and direct links into all **11 modular 404-clock Volumes** (`appendix_4444/Vol_01..Vol_11.md`).
- [**Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**](chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md) — Step-by-step algebraic, analytic, and geometric manual proving the exact **Theorem 3.1 single-term dichotomy** for degree-1 Möbius maps (single $`{}_1F_0`$ iff $a = 0$ unshifted or $b = 0$ $x$-shifted, including Newsvendor $\phi(x)$ and Bose–Einstein/Planck $\mu(t)$ — versus canonical split $`g(0) + g'(0)x\cdot {}_1F_0`$ whenever $a, b \neq 0$), finite partial-fraction linear combinations of $`{}_1F_0`$ / $`{}_2F_1`$ pole blocks for arbitrary multi-pole higher-degree maps on $`\lvert x \rvert \lt \min_j \lvert p_j \rvert`$, single-$`{}_{d+1}F_d`$ collapse strictly in the repeated single-pole case $P(u)/(1 - u)^m$ with $\deg P \lt m$, $P(0) \neq 0$, and $`\alpha_j \notin \mathbb{Z}_{\le 0}`$, the $H$-Harmonic Argand Clock roots-of-unity filter (`H = 1..360` and all 72 primes), and the reverse index-ratio bridge to Euler's $`{}_0F_0`$, Planck thermal sums, and SVH $`{}_3F_2(2/3, 11/12, 17/12;\thinspace 1, 1;\thinspace t)`$ (`fig_24`–`fig_28`).
- [**Chapter 3 High-School Companion — Plain-English Step-by-Step Guide to Hypergeometric Series (`study_guides/`)**](study_guides/Ch03_High_School_Companion_Hypergeometric_Series_Step_by_Step.md) — Friendly Algebra 2 / AP Calculus companion decoding rising factorials $(a)_n$, the three-box semicolon/dash notation (`−`), slow-motion algebra through all 6 steps on `CLK-0001`, Heaviside cover-up partial fractions, invisible complex poles $\pm i$, $H = 1 \dots 360$ clock sieves, and guided warmup solutions.
- [**Master 4,444-Clock CSV Dataset (`4,444` rows × `26` columns)**](data/SVH_4444_Rational_Argand_Clocks.csv) — Clean RFC 4180 table of every verified single-variable rational expression (`CLK-0001` – `CLK-4444`).
- [**Visual Animation and 3D Calibration of Argand Clocks in Real Time (`1/1` to `1/360`, Primes & Hypergeometric Bridge)**](Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/README.md) — Zero-dependency interactive 3D studio ([`SVH_3D_Argand_Clock_Harmonics_360.html`](Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/SVH_3D_Argand_Clock_Harmonics_360.html)) and [**Illustrated Studio Guidebook (with 6 Live 3D Captures)**](Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/GUIDE_3D_Argand_Clock_Harmonics_360.md) featuring Top Dial & Underneath Conjugate Dial full-360° rotation, *Perplexity Side Quests III* across all 360 harmonics (72 primes $\le 360$, 24 divisors of 360), live rational-term sliders for all 11 classes, Plane $\Phi$ Möbius/Julia calibration, and the hypergeometric series bridge.

### Complete 11-Volume 4,444-Clock Index (`11 × 404 = 4,444`)

| Volume | Entries | Rational Classification | Teaching Graphic |
| :---: | :---: | :--- | :--- |
| [**Vol 01**](appendix_4444/Vol_01_Unit_Asymptote_Positive_Residue.md) | `CLK-0001`–`0404` | Unit-Asymptote Positive-Residue Clocks ($A = 1, K \gt 0$) | [`fig_11`](figures/fig_11_class01_unit_asymptote_clocks.svg) |
| [**Vol 02**](appendix_4444/Vol_02_Newsvendor_Critical_Fractiles.md) | `CLK-0405`–`0808` | Newsvendor Critical-Fractile Clocks ($A = 1, K \lt 0$) | [`fig_12`](figures/fig_12_class02_newsvendor_normal_e_bridge.svg) |
| [**Vol 03**](appendix_4444/Vol_03_Multi_Asymptote_Positive_Floor.md) | `CLK-0809`–`1212` | Multi-Asymptote Positive-Floor Clocks ($A = 2..7, K \gt 0$) | [`fig_13`](figures/fig_13_class03_multi_asymptote_staircase.svg) |
| [**Vol 04**](appendix_4444/Vol_04_Saturation_Ceiling_Kinetics.md) | `CLK-1213`–`1616` | Saturation Ceiling & Kinetics Clocks ($A = 2..7, K \lt 0$) | [`fig_14`](figures/fig_14_class04_saturation_ceiling_tangents.svg) |
| [**Vol 05**](appendix_4444/Vol_05_Positive_Pole_Mirror_Concavity.md) | `CLK-1617`–`2020` | Positive-Pole Mirror Clocks ($z_{\text{pole}} \gt 0$) | [`fig_15`](figures/fig_15_class05_positive_pole_mirror_concavity.svg) |
| [**Vol 06**](appendix_4444/Vol_06_Euler_e_Pade_Cayley_Clocks.md) | `CLK-2021`–`2424` | Euler's Number $e$ & Padé/Cayley Rational Clocks | [`fig_16`](figures/fig_16_class06_euler_e_pade_cayley_circle.svg) |
| [**Vol 07**](appendix_4444/Vol_07_Fractional_Pole_Non_Monic.md) | `CLK-2425`–`2828` | Fractional-Pole Non-Monic Clocks ($c = 2..6$) | [`fig_17`](figures/fig_17_class07_fractional_pole_high_ticks.svg) |
| [**Vol 08**](appendix_4444/Vol_08_Proper_Zero_Asymptote_Hyperbolas.md) | `CLK-2829`–`3232` | Proper Zero-Asymptote Reciprocal Clocks ($A = 0$) | [`fig_18`](figures/fig_18_class08_proper_zero_asymptote_area.svg) |
| [**Vol 09**](appendix_4444/Vol_09_Negative_Asymptote_Reflections.md) | `CLK-3233`–`3636` | Negative-Asymptote Inverted Reflection Clocks ($A \lt 0$) | [`fig_19`](figures/fig_19_class09_negative_asymptote_reflections.svg) |
| [**Vol 10**](appendix_4444/Vol_10_Metallic_Ratio_Cobweb_Orbits.md) | `CLK-3637`–`4040` | Metallic-Ratio & Square-Root Fixed-Point Clocks | [`fig_20`](figures/fig_20_class10_metallic_ratio_cobweb_orbits.svg) |
| [**Vol 11**](appendix_4444/Vol_11_Period2_Involutions_and_Fractals.md) | `CLK-4041`–`4444` | Exact Period-2 Involutions & Fractal Threshold Clocks | [`fig_21`](figures/fig_21_class11_period2_involution_fractals.svg) |

---

## Reproducing All 4,444 Clocks, 29 Vector SVGs, Study Guides & Audits

Zero external gems or packages are required on macOS:

```zsh
/usr/bin/ruby scripts/generate_figures.rb
/usr/bin/ruby scripts/generate_ch03_figures.rb
/usr/bin/ruby scripts/generate_appendix_4444.rb
/usr/bin/ruby scripts/generate_pattern_study_guide.rb
/usr/bin/ruby scripts/audit_repo.rb
```

---

## Notation & Legal Notice

- The extended complex plane is denoted exclusively by capital Phi ($\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$); the standard Normal CDF is denoted $\Phi_{\text{norm}}$.
- Complex numbers are framed geometrically as fractal vectors or endpoints of rotation vectors anchored at the origin.
- Non-factorial exclamation marks are omitted throughout prose and figure labels.
- See [`LICENSE.md`](LICENSE.md) for 17 U.S.C. § 102(b) public-commons attribution and SVH prose/diagram copyright terms.
