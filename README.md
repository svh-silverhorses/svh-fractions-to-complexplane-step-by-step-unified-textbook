# SVH Unified Textbook — From Basic Fractions to Calibrated Argand Clocks on $\Phi$

**SVH ✧ Silver Horses — ⚜ The Philosophers**  
**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)

This GitHub-native textbook repository opens with **Chapter 1** (built directly upon *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*) and expands in **Chapter 2 & Appendix Volumes 01–11** into an illustrated teaching tour and machine-verified catalog of **4,444 distinct single-variable rational expressions** (`CLK-0001` through `CLK-4444`, organized as $11 \times 404 = 4{,}444$), sprinkling **21 custom vector SVG diagrams** and **rotating teaching commentaries** on tangent lines, derivatives, Euler's number $e$, actual function graphs, concavity, calibrated Argand clocks, and degree-2 fractals throughout.

---

## Chapters, 11 Modular Appendix Volumes & Master CSV

- [**Chapter 1 — From Basic Fractions to Calibrated Argand Clocks on $\Phi$**](chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) — Basic arithmetic fractions, full worked derivation for $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ ($12 : 60$ clock, $72$ outer sixth-ticks), universal 7-step rational-to-clock protocol, classic $12 : 72$ reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$, Newsvendor critical fractiles $\phi(x) = \frac{x}{x + 1} = \frac{3 - g(x)}{2}$, Apollonius ratio circles, and fractals on $\Phi$.
- [**Chapter 2 — Eleven Rational-Function Classifications & The 4,444-Clock Critical-Fractile Atlas**](chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) — Illustrated master tour across all 11 rational classifications with sprinkled function/clock graphics, rotating commentaries (tangent lines, derivatives, Euler's $e$, function graphs, concavity, cobweb orbits, fractals), showcase tables, and direct links into all **11 modular 404-clock Volumes** (`appendix_4444/Vol_01..Vol_11.md`).
- [**Master 4,444-Clock CSV Dataset (`4,444` rows × `26` columns)**](data/SVH_4444_Rational_Argand_Clocks.csv) — Clean RFC 4180 table of every verified single-variable rational expression (`CLK-0001` – `CLK-4444`).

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

## Reproducing All 4,444 Clocks, 21 Vector SVGs & Audits

Zero external gems or packages are required on macOS:

```zsh
/usr/bin/ruby scripts/generate_figures.rb
/usr/bin/ruby scripts/generate_appendix_4444.rb
/usr/bin/ruby scripts/audit_repo.rb
```

---

## Notation & Legal Notice

- The extended complex plane is denoted exclusively by capital Phi ($\Phi = \mathbb{C} \cup \{\infty\}$); the standard Normal CDF is denoted $\Phi_{\text{norm}}$.
- Complex numbers are framed geometrically as fractal vectors or endpoints of rotation vectors anchored at the origin.
- Non-factorial exclamation marks are omitted throughout prose and figure labels.
- See [`LICENSE.md`](LICENSE.md) for 17 U.S.C. § 102(b) public-commons attribution and SVH prose/diagram copyright terms.
