# Chapter 3 Companion — High-School Step-by-Step Guide to Hypergeometric Series

> **Who This Page Is For:** Anyone reading [**Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md) who wants **every symbol, semicolon, dash, algebra step, and formula translated into plain Algebra 2, Precalculus, and AP Calculus language** — starting with ordinary numbers before touching any Greek letters or advanced theorems.

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Companion To:** [**Chapter 3 (Full Technical Manual)**](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md)  
> **Quick Navigation:** [Repository Home](../README.md) &nbsp;|&nbsp; [Reader's Guide](../GUIDE_Reading_Argand_Clock_Tables.md) &nbsp;|&nbsp; [Chapter 1](../chapters/Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) &nbsp;|&nbsp; [Chapter 2](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) &nbsp;|&nbsp; [Chapter 3 (Full Manual)](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md) &nbsp;|&nbsp; [3D Interactive Studio Guidebook](../Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/GUIDE_3D_Argand_Clock_Harmonics_360.md)

---

## The Entire Chapter in Three Plain-English Sentences

1. In Algebra 2 you already learned the **infinite geometric series**: $\frac{1}{1 - u} = 1 + u + u^2 + u^3 + \cdots$ whenever $\lvert u \rvert \lt 1$ (each term multiplies the previous term by the same constant $u$).
2. A **hypergeometric series** is just the upgraded version where the multiplier from one term to the next is allowed to be a **fraction involving the step number $n$** (instead of only a fixed constant).
3. Every single rational expression from high-school algebra — like $\frac{x^2 - 9}{x^2 - x - 6}$ or $\frac{1 + x}{(1 - x)^2}$ — can be rewritten as one or more of these series using nothing harder than **factoring, factoring out a constant, and partial fractions**.

---

## Part 1 — Decoding the Symbols Before Doing Any Algebra (Explaining Section 3.1)

Chapter 3 opens with two symbols that look intimidating at first glance: **$(a)_n$** and **${}_pF_q(\dots;\thinspace \dots;\thinspace z)$**. Both are actually simple shorthand built from basic multiplication.

### 1A. What Is the Rising Factorial $(a)_n$?

You already know the ordinary **falling factorial** $4!$: start at $4$ and multiply **downward** by $1$ each step:

$$
4! = 4 \times 3 \times 2 \times 1 = 24.
$$

The **Pochhammer symbol $(a)_n$** (also called the **rising factorial**) simply flips the direction: **start at $a$ and multiply upward by $+1$, using exactly $n$ numbers in a row**:

| Symbol | Meaning ("Start at $a$, take $n$ steps upward") | Exact Arithmetic Value |
| :--- | :--- | :--- |
| $(a)_0$ | Multiply zero numbers together (same rule as $0! = 1$) | $1$ (always, for any $a$) |
| $(1)_4$ | Start at $1$, take $4$ steps up: $1 \cdot 2 \cdot 3 \cdot 4$ | $24 = 4!$ (in general, $(1)_n = n!$) |
| $(2)_3$ | Start at $2$, take $3$ steps up: $2 \cdot 3 \cdot 4$ | $24$ |
| $(5)_3$ | Start at $5$, take $3$ steps up: $5 \cdot 6 \cdot 7$ | $210$ |
| $\left(\frac{1}{2}\right)_3$ | Start at $\frac{1}{2}$, add $1$ each time: $\frac{1}{2} \cdot \frac{3}{2} \cdot \frac{5}{2}$ | $\frac{15}{8}$ |

Two tiny arithmetic tricks with $(a)_n$ power almost the entire chapter:

- **Trick 1 — The Domino Cancellation Trick:** What happens when you divide $(c + 1)_n$ by $(c)_n$? Try it with $c = 5$ and $n = 3$: $\frac{(6)_3}{(5)_3} = \frac{6 \cdot 7 \cdot 8}{5 \cdot 6 \cdot 7} = \frac{8}{5} = 1 + \frac{3}{5}$. Every middle number ($6$ and $7$) cancels like falling dominoes, leaving only the **last number on top** ($c + n$) over the **first number on the bottom** ($c$): $\frac{(c + 1)_n}{(c)_n} = \frac{c + n}{c} = 1 + \frac{n}{c}$.
- **Trick 2 — The Auto-Stop Switch:** Start at a negative integer like $a = -3$ and step upward by $+1$:
  - $(-3)_0 = 1$, $(-3)_1 = -3$, $(-3)_2 = (-3)(-2) = 6$, $(-3)_3 = (-3)(-2)(-1) = -6$.
  - At $n = 4$: $(-3)_4 = (-3)(-2)(-1)(0) = 0$. Once the ladder hits $0$, every term afterward is $0$, so the infinite series **automatically shuts off** and becomes a finite polynomial.

---

### 1B. How to Read ${}_pF_q(\text{Slot 1};\thinspace \text{Slot 2};\thinspace \text{Slot 3})$ — The Three-Box Decoder

Whenever you see something like ${}_1F_0(1;\thinspace -;\thinspace u)$ or ${}_0F_0(-;\thinspace -;\thinspace x)$, do not let the semicolons or dashes throw you off. The **two semicolons split the parentheses into three labeled boxes**:

| Box | Position Inside `( ... )` | What Goes Inside |
| :--- | :--- | :--- |
| **Box 1 (Upstairs)** | Before the first `;` | The **$p$ upstairs parameters** $a_1, \dots, a_p$ (their rising factorials go in the **numerator**) |
| **Box 2 (Downstairs)** | Between the two `;`s | The **$q$ downstairs parameters** $b_1, \dots, b_q$ (their rising factorials go in the **denominator**) |
| **Box 3 (Input)** | After the second `;` | The **input variable** ($x$, $u$, $t$, or $z$) that gets raised to the $n$-th power |

And what does a **dash (`−`)** mean inside Box 1 or Box 2? **It simply means "empty box — zero parameters in this slot."**

Look at how clean the four main hypergeometric functions in Chapter 3 become once you read the three boxes:

| Notation | Box 1 (Upstairs) | Box 2 (Downstairs) | What the Sum $\sum \frac{\text{Box 1}}{\text{Box 2}} \cdot \frac{(\text{Box 3})^n}{n!}$ Produces |
| :--- | :--- | :--- | :--- |
| $`{}_0F_0(-;\thinspace -;\thinspace x)`$ | Empty (`−`) | Empty (`−`) | $`\sum_{n=0}^{\infty} \frac{x^n}{n!} = 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!} + \cdots = e^x`$ |
| $`{}_1F_0(1;\thinspace -;\thinspace u)`$ | One number: $1$ | Empty (`−`) | Since $`(1)_n = n!`$ cancels $n!$, this is $`\sum_{n=0}^{\infty} u^n = \frac{1}{1 - u}`$ |
| $`{}_1F_0(2;\thinspace -;\thinspace u)`$ | One number: $2$ | Empty (`−`) | Since $`(2)_n / n! = n + 1`$, this is $1 + 2u + 3u^2 + 4u^3 + \cdots = \frac{1}{(1 - u)^2}$ |
| $`{}_2F_1(a, b;\thinspace c;\thinspace z)`$ | Two numbers: $a, b$ | One number: $c$ | $`\sum_{n=0}^{\infty} \frac{(a)_n (b)_n}{(c)_n} \cdot \frac{z^n}{n!}`$ (Gauss's famous series for double poles, $\ln$, and $\arctan$) |

### 1C. The One-Line Test for Whether Any Series Is Hypergeometric

Write a power series as $c_0 + c_1 z + c_2 z^2 + c_3 z^3 + \cdots$ and divide each coefficient by the one before it ($c_{n+1} / c_n$):
- If $c_{n+1} / c_n$ is a **constant** (like $1$ or $-\frac{1}{2}$), it is a basic **geometric series**.
- If $c_{n+1} / c_n$ is **any fraction made of polynomials in $n$** (like $\frac{1}{n + 1}$ or $\frac{2n + 3}{2n + 1}$), it is a **hypergeometric series** — and the factors on top tell you Box 1 while the factors on the bottom tell you Box 2.

---

## Part 2 — Walking Through All 6 Steps of Section 3.2 in Slow Motion

Let's apply every single one of Chapter 3's **six steps** to our flagship Chapter 1 fraction (`CLK-0001`), showing every single line of high-school algebra with zero steps skipped:

$$
R(x) = \frac{x^2 - 9}{x^2 - x - 6}.
$$

### Warmup (Algebra 1 Factoring & Division)

1. Factor top and bottom: $R(x) = \frac{(x - 3)(x + 3)}{(x - 3)(x + 2)}$.
2. Cancel $(x - 3)$ (remembering there is a **removable hole** at $x = 3$): $g(x) = \frac{x + 3}{x + 2}$.
3. Rewrite the improper fraction as a mixed number by writing $x + 3 = (x + 2) + 1$:

$$
g(x) = \frac{(x + 2) + 1}{x + 2} = 1 + \frac{1}{x + 2}.
$$

From this mixed form, read three numbers immediately: **floor asymptote $A = 1$**, **numerator residue $K = 1$**, and **vertical pole wall $p = -2$** (where the denominator $x + 2$ hits zero).

---

### Step 1 — Force the Denominator to Look Like `(1 − u)`

Our Algebra 2 geometric series formula $\frac{1}{1 - u} = 1 + u + u^2 + u^3 + \cdots$ **requires a $1$ in the front of the denominator**. Right now our denominator is $2 + x$ (it starts with $2$, not $1$).

Fix that in one move by factoring $2$ out of $(2 + x)$:

$$
\frac{1}{x + 2} = \frac{1}{2\left(1 + \frac{x}{2}\right)} = \frac{1}{2} \cdot \frac{1}{1 - \left(-\frac{x}{2}\right)}.
$$

Now set $u = -\frac{x}{2}$ and drop it straight into $\frac{1}{1 - u} = {}_1F_0(1;\thinspace -;\thinspace u)$:

$$
g(x) = 1 + \frac{1}{2} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right) = 1 + \frac{1}{2}\left(1 - \frac{x}{2} + \frac{x^2}{4} - \frac{x^3}{8} + \frac{x^4}{16} - \cdots\right).
$$

---

### Step 2 — Expose the Origin Tangent Line $T_0(x)$ From Calculus 1

Distribute the $\frac{1}{2}$ in Step 1 and combine the two constant numbers at the front ($1 + \frac{1}{2} = \frac{3}{2}$):

$$
g(x) = \underbrace{\frac{3}{2} - \frac{1}{4}x}_{\text{exact tangent line } T_0(x)} + \frac{1}{8}x^2 - \frac{1}{16}x^3 + \frac{1}{32}x^4 - \cdots.
$$

Look at the first two terms: $\frac{3}{2} - \frac{1}{4}x$ is literally the **Calculus 1 tangent line** at $x = 0$ ($g(0) = \frac{3}{2}$ and slope $g'(0) = -\frac{1}{4}$). Factor $-\frac{1}{4}x$ out of everything after $\frac{3}{2}$ to get Chapter 3's **Calculus-Anchored Formula**:

$$
g(x) = \frac{3}{2} - \frac{1}{4}x \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right).
$$

**Plug in $x = 1$ to watch it lock onto the exact answer $g(1) = \frac{4}{3} \approx 1.33333$:**

| Terms Kept | Partial Sum Expression at $x = 1$ | Decimal Value | Distance From Exact $4/3 \approx 1.33333$ |
| :---: | :--- | :---: | :---: |
| $N = 0$ | $1.5$ | `1.50000` | `+0.16667` |
| $N = 1$ (Tangent $T_0$) | $1.5 - 0.25$ | `1.25000` | `−0.08333` |
| $N = 2$ (Curvature) | $1.5 - 0.25 + 0.125$ | `1.37500` | `+0.04167` |
| $N = 3$ | $1.375 - 0.0625$ | `1.31250` | `−0.02083` |
| $N = 4$ | $1.3125 + 0.03125$ | `1.34375` | `+0.01042` |
| $N = 8$ | Sum through $x^8$ | `1.33398` | `+0.00065` |

Notice how the error cuts **exactly in half** every single term (because $\lvert u \rvert = \lvert -1/2 \rvert = 1/2$).

---

### Step 3 — Why Does the Constant $\frac{3}{2}$ Have to Sit Outside? (Theorem 3.1 Made Intuitive)

Students often ask: "Why couldn't we squish $\frac{3}{2} - \frac{1}{4}x + \frac{1}{8}x^2 - \frac{1}{16}x^3 + \cdots$ into ONE single hypergeometric symbol without $\frac{3}{2} + \cdots$ out front?"

Check the **step-by-step multiplier** $c_{n+1} / c_n$ of that list of coefficients ($\frac{3}{2},\enspace -\frac{1}{4},\enspace +\frac{1}{8},\enspace -\frac{1}{16},\enspace +\frac{1}{32},\enspace \dots$):
- From $n = 0$ to $n = 1$: $\frac{-1/4}{3/2} = -\frac{1}{6}$.
- From $n = 1$ to $n = 2$: $\frac{+1/8}{-1/4} = -\frac{1}{2}$.
- From $n = 2$ to $n = 3$: $\frac{-1/16}{+1/8} = -\frac{1}{2}$.
- Every single step forever after: $-\frac{1}{2}$.

A smooth fraction formula in $n$ **cannot** output $-\frac{1}{2}$ for every single integer $n = 1, 2, 3, 4, \dots$ and yet suddenly output a different number ($-\frac{1}{6}$) at $n = 0$. (In Algebra 2, if a rational function equals $-\frac{1}{2}$ infinitely many times, it has to equal $-\frac{1}{2}$ everywhere.)

That is the entire secret behind **Theorem 3.1**:
- **Class 08 (Proper fractions, $a = 0$):** Like $\frac{1}{x + 1} = 1 - x + x^2 - x^3 + \cdots$. Every step — **including the very first step** — multiplies by $-1$, so **one single unshifted ${}_1F_0$ works**.
- **Class 02 (Zero at origin, $b = 0$):** Like Newsvendor $\frac{x}{x + 1} = x - x^2 + x^3 - \cdots$. Pull out $x$, and every step multiplies by $-1$, so **one single $x$-shifted ${}_1F_0$ works**.
- **All other degree-1 clocks ($a \neq 0$ and $b \neq 0$):** Pulling the constant $g(0)$ out front removes the one-step jump and leaves a pure geometric engine behind it.

---

### Step 4 — The Convergence Bubble & The Danger Wall (Unrolling Circle $\lvert z \rvert = \lvert p \rvert$)

In Algebra 2, $\frac{1}{1 - u} = 1 + u + u^2 + \cdots$ works **only when $\lvert u \rvert \lt 1$**. Plug in $u = -\frac{x}{2}$:

$$
\left\lvert -\frac{x}{2} \right\rvert \lt 1 \iff \lvert x \rvert \lt 2.
$$

Think of the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$ (where every complex number is a rotation vector anchored at the origin) as a flat floor with a vertical pole wall planted at $z = -2$. Stand at the origin $z = 0$ and blow up a circular bubble around yourself until it touches that pole:
- **Strictly inside the bubble ($\lvert z \rvert \lt 2$):** Every term shrinks geometrically toward zero — the series converges smoothly.
- **Right on the boundary border ($\lvert z \rvert = 2$):** The bubble hits the pole wall at $z = -2$, so the series diverges along the entire boundary edge.

---

### Step 5 — Escaping Outside the Bubble (The Twin Outer Series for $\lvert z \rvert \gt 2$)

What if you need to evaluate $g(x) = 1 + \frac{1}{x + 2}$ at $x = 3$ or $x = 10$ — points **outside** the bubble $\lvert x \rvert \lt 2$?

Go back to $\frac{1}{x + 2}$. In Step 1 we factored out $2$ because $2$ was bigger than $\lvert x \rvert$. Outside the bubble, **$\lvert x \rvert$ is bigger than $2$** — so **factor out $x$ instead of $2$**:

$$
g(x) = 1 + \frac{1}{x + 2} = 1 + \frac{1}{x\left(1 + \frac{2}{x}\right)} = 1 + \frac{1}{x} \cdot \frac{1}{1 - \left(-\frac{2}{x}\right)} = 1 + \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{2}{x}\right).
$$

Now the input is $u = -\frac{2}{x}$, which obeys $\lvert u \rvert \lt 1$ whenever **$\lvert x \rvert \gt 2$** — covering the entire outside of the bubble all the way out to $\infty$.

---

### Step 6 — Filling In the Removable Hole $x = 3$

Because the hole $r = 3$ lies outside the inner bubble ($\lvert 3 \rvert \gt 2$), plug $x = 3$ straight into our **Step 5 outer series**:

$$
g(3) = 1 + \frac{1}{3}\left(1 - \frac{2}{3} + \frac{4}{9} - \frac{8}{27} + \cdots\right) = 1 + \frac{1/3}{1 - (-2/3)} = 1 + \frac{1/3}{5/3} = 1 + \frac{1}{5} = \frac{6}{5} = 1.2.
$$

The hole limit $\lim_{x \to 3} \frac{x^2 - 9}{x^2 - x - 6} = \frac{6}{5}$ drops out identically.

![Figure 3.1 — Inner convergence of CLK-0001 partial sums alongside Twin Disk Duality on extended plane Phi](../figures/fig_24_rational_to_hypergeometric_pipeline.svg)

---

## Part 3 — Euler's $e^x$ vs. Rational Padé & Sorting All 11 Clock Classes (Explaining Section 3.3)

### Why $\frac{2 + x}{2 - x}$ Imitates $e^x$ So Closely Near Zero

Compare the series for Euler's exponential $e^x$ (`CLK-2021`'s target) against the simple rational fraction $\frac{2 + x}{2 - x} = 1 + x \cdot {}_1F_0(1;\thinspace -;\thinspace x/2)$ term by term:

| Power of $x$ | Euler's $e^x = {}_0F_0(-;\thinspace -;\thinspace x)$ | Rational Padé $\frac{2 + x}{2 - x}$ | Match or Gap? |
| :---: | :---: | :---: | :--- |
| $x^0$ (height) | $1$ | $1$ | **Exact tie** ($y(0) = 1$) |
| $x^1$ (slope) | $+1x$ | $+1x$ | **Exact tie** (same tangent $y = 1 + x$) |
| $x^2$ (bend) | $+\frac{1}{2}x^2$ | $+\frac{1}{2}x^2$ | **Exact tie** (same curvature $y''(0) = 1$) |
| $x^3$ | $+\frac{1}{6}x^3$ | $+\frac{1}{4}x^3$ | **First split** ($\frac{1}{4} - \frac{1}{6} = \frac{1}{12}$) |
| Step Rule | Multiply by $\frac{x}{n + 1}$ (shrinks forever) | Multiply by $\frac{x}{2}$ (fixed constant) | $e^x$ converges everywhere; Padé hits pole $x = 2$ |

Look how clear that is: **$e^x$ keeps dividing by larger and larger integers ($1, 2, 3, 4, 5, \dots$), so its terms eventually shrink for ANY $x$**. The rational Padé clock divides by $2$ forever, so it matches $e^x$ through height, slope, and bend, then diverges once $\lvert x \rvert$ reaches $2$.

### Five-Second Pocket Compass for All 11 Clock Families (`C01`–`C11`)

Every single one of the 4,444 clocks in Chapter 2 falls into one of four simple hypergeometric shapes:
1. **Pure Single Term (No Constant Outside):** **Class 08** (`Vol_08`, $A = 0$) — e.g. $\frac{1}{x + 1} = {}_1F_0(1;\thinspace -;\thinspace -x)$.
2. **Shifted Single Term ($x \cdot {}_1F_0$):** **Class 02** Newsvendor (`Vol_02`, $g(0) = 0$) — e.g. $\frac{x}{x + 1} = x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$.
3. **Standard Split ($g(0) + g'(0)x \cdot {}_1F_0$):** **Classes 01, 03, 04, 05, 06, 09, 10** — constant height $g(0)$ plus origin slope $g'(0)x$ times ${}_1F_0(1;\thinspace -;\thinspace x/p)$.
4. **Compressed-Bubble Clocks ($\lvert p \rvert \lt 1$):** **Class 07** (`Vol_07`) and **Class 11** (`Vol_11`) where $c \ge 2$ pulls the fractional pole $p = -d/c$ inside the unit circle, shrinking the convergence bubble to radius $\lvert d/c \rvert$.

---

## Part 4 — Higher-Degree Fractions, Double Poles & Invisible Complex Poles (Explaining Section 3.4)

What if a fraction has degree 2, 3, or 10 on the bottom instead of degree 1? Follow the **4-Stage Kitchen Recipe**:

### Stage 1 & Stage 2 — Break Any Big Fraction Into Simple Pole Pieces (Cover-Up Shortcut)

Take Chapter 3's perturbed degree-2 example where the hole at $x = 3$ breaks open into a second pole:

$$
R_1(x) = \frac{x^2 - 8}{(x + 2)(x - 3)} = \frac{x^2 - 8}{x^2 - x - 6}.
$$

1. **Long division (Stage 1):** Since top and bottom both start with $x^2$, pull out $1$: $R_1(x) = 1 + \frac{(x^2 - 8) - (x^2 - x - 6)}{(x + 2)(x - 3)} = 1 + \frac{x - 2}{(x + 2)(x - 3)}$.
2. **Heaviside finger cover-up (Stage 2):** Split $\frac{x - 2}{(x + 2)(x - 3)} = \frac{K_1}{x + 2} + \frac{K_2}{x - 3}$ in two seconds:
   - To find $K_1$, **cover $(x + 2)$ with your finger** and plug $x = -2$ into what's left: $K_1 = \frac{-2 - 2}{-2 - 3} = \frac{-4}{-5} = \frac{4}{5}$.
   - To find $K_2$, **cover $(x - 3)$ with your finger** and plug $x = 3$ into what's left: $K_2 = \frac{3 - 2}{3 + 2} = \frac{1}{5}$.
3. **Turn each piece into its own ${}_1F_0$ (Stage 3):**
   - $\frac{4/5}{x + 2} = \frac{4/5}{2(1 + x/2)} = \frac{2}{5}\thinspace{}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right)$ (safe inside $\lvert x \rvert \lt 2$).
   - $\frac{1/5}{x - 3} = \frac{1/5}{-3(1 - x/3)} = -\frac{1}{15}\thinspace{}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{3}\right)$ (safe inside $\lvert x \rvert \lt 3$).

**Which radius wins?** Your convergence bubble around $x = 0$ pops on **whichever pole wall it hits FIRST**. Since $2 \lt 3$, the combined series converges strictly on **$\lvert x \rvert \lt 2$**.

### Stage 4 — When a Double Pole Collapses Into ONE Single ${}_2F_1$

Take $S(x) = \frac{1 + x}{(1 - x)^2}$. You already know from Part 1B that $\frac{1}{1 - x} = 1 + x + x^2 + x^3 + \cdots$ and $\frac{1}{(1 - x)^2} = 1 + 2x + 3x^2 + 4x^3 + \cdots$. Multiply the second one by $(1 + x)$:

$$
(1 + x)(1 + 2x + 3x^2 + 4x^3 + \cdots) = 1 + (1 + 2)x + (2 + 3)x^2 + (3 + 4)x^3 + \cdots = 1 + 3x + 5x^2 + 7x^3 + \cdots.
$$

Look at the coefficients: **$1, 3, 5, 7, 9, \dots = 2n + 1$** (every odd number). Rewrite $2n + 1$ using the **Part 1A Domino Cancellation Trick** with $c = \frac{1}{2}$:

$$
2n + 1 = 1 + \frac{n}{1/2} = \frac{(3/2)_n}{(1/2)_n}.
$$

Drop that straight into the 3-Box hypergeometric machine (putting $1$ and $\frac{3}{2}$ in Box 1, and $\frac{1}{2}$ in Box 2):

$$
\frac{1 + x}{(1 - x)^2} = \sum_{n=0}^{\infty} \frac{(1)_n (3/2)_n}{(1/2)_n} \cdot \frac{x^n}{n!} = {}_2F_1\left(1,\enspace \frac{3}{2};\thinspace \frac{1}{2};\thinspace x\right).
$$

![Figure 3.2 — Euler 0F0 vs Pade 1F0 on the left and Single-Term 2F1 Double-Pole Collapse on the right](../figures/fig_25_euler_pade_vs_0F0_and_double_pole_2F1.svg)

### The Invisible-Wall Puzzler: Why $\frac{1}{1 + x^2}$ and $\arctan x$ Still Pop at $x = \pm 1$

Look at the smooth bell curve $y = \frac{1}{1 + x^2}$ on a high-school graphing calculator. It has **zero vertical asymptotes** anywhere on the real x-axis. Plug $u = -x^2$ into $\frac{1}{1 - u}$:

$$
\frac{1}{1 + x^2} = 1 - x^2 + x^4 - x^6 + x^8 - \cdots = {}_1F_0(1;\thinspace -;\thinspace -x^2).
$$

Why does that series suddenly fail at $x = 1$ ($1 - 1 + 1 - 1 + \cdots$ never settles) even though $\frac{1}{1 + 1^2} = \frac{1}{2}$ is completely smooth? **Because $1 + x^2 = 0$ DOES have two poles — they are sitting invisibly off the real line at $z = +i$ and $z = -i$ on the complex plane $\Phi$.** Both invisible poles sit at distance $1$ from the origin, so your circular convergence bubble hits them at radius $1$ and caps the real-line series at $\lvert x \rvert \lt 1$.

Now take the AP Calculus antiderivative term by term ($\int t^{2n}\thinspace dt = \frac{x^{2n+1}}{2n+1}$):

$$
\arctan x = \int_0^x \frac{dt}{1 + t^2} = x - \frac{x^3}{3} + \frac{x^5}{5} - \frac{x^7}{7} + \cdots.
$$

Because dividing by $2n + 1$ puts the Domino Trick **upside down** ($\frac{1}{2n + 1} = \frac{(1/2)_n}{(3/2)_n}$), integrating turns ${}_1F_0$ directly into the famous Gauss hypergeometric series $x \cdot {}_2F_1\left(\frac{1}{2}, 1;\thinspace \frac{3}{2};\thinspace -x^2\right)$.

![Figure 3.3 — Perturbed degree-2 two-pole interference and complex conjugate poles at ±i capping arctan(x)](../figures/fig_26_perturbed_degree2_two_pole_interference.svg)

---

## Part 5 — How the 360° Argand Clock Works Like a Sieve (Explaining Section 3.5)

Section 3.5 talks about **roots-of-unity Lobe and Seam averages** $L_F^{(H)}(t)$ and $S_F^{(H)}(t)$. Before touching $H = 6$ or $H = 360$, watch how the exact same trick works when **$H = 1$ (using just $+t$ and $-t$)**:

Take **any** series $F(t) = b_0 + b_1 t + b_2 t^2 + b_3 t^3 + b_4 t^4 + \cdots$. Now plug in $+t$ (Lobe) and $-t$ (Seam):
- $F(+t) = b_0 + b_1 t + b_2 t^2 + b_3 t^3 + b_4 t^4 + \cdots$
- $F(-t) = b_0 - b_1 t + b_2 t^2 - b_3 t^3 + b_4 t^4 - \cdots$

Subtract the second line from the first line and divide by $2$:

$$
\frac{F(+t) - F(-t)}{2} = b_1 t + b_3 t^3 + b_5 t^5 + \cdots.
$$

Every even power ($0, 2, 4, \dots$) canceled cleanly, leaving **only the odd powers $1, 3, 5, \dots$**.

Now upgrade that exact tug-of-war cancellation from **2 directions** ($H = 1$) to **$H$ equally spaced clock directions around a $360^\circ$ circle** (`H = 1..360` in our 3D Studio):
- **Lobe Average $L_F^{(H)}(t)$:** Sample $F$ at all $H$ cyan Lobe angles ($0^\circ, \frac{360^\circ}{H}, \dots$) and average them. Every power $t^n$ where $n$ is NOT a multiple of $H$ points in balanced directions around the origin and cancels to zero, leaving **only multiples of $H$**: $b_0 + b_H t^H + b_{2H} t^{2H} + b_{3H} t^{3H} + \cdots$.
- **Seam Average $S_F^{(H)}(t)$:** Sample $F$ at the $H$ gold Seam angles halfway between Lobes (shifted by $\frac{180^\circ}{H}$). That half-step flips the sign of every **odd** multiple of $H$: $b_0 - b_H t^H + b_{2H} t^{2H} - b_{3H} t^{3H} + \cdots$.
- **Half-Difference $\frac{L_F^{(H)}(t) - S_F^{(H)}(t)}{2}$:** Cancels $0, 2H, 4H, \dots$ and isolates **ONLY the odd multiples of $H$**: $b_H t^H + b_{3H} t^{3H} + b_{5H} t^{5H} + \cdots$.

For the **Sixth Harmonic Clock ($H = 6$)**, the surviving slots are **$n = 6, 18, 30, 42, \dots$**. For a **Prime Harmonic like $H = 7$**, the surviving slots jump to **$n = 7, 21, 35, 49, \dots$** — and because $7$ is prime, it cannot break into smaller equal sub-clocks, so every nonzero fraction $1/7, 2/7, 3/7, 4/7, 5/7, 6/7$ visits all 7 spokes cleanly without repeating early.

![Figure 3.4 — H-Harmonic Argand Clock sampling wheel and surviving spectrum for H = 6](../figures/fig_27_harmonic_clock_roots_of_unity_filter_360.svg)

---

## Part 6 — Working Backwards: How Simple Index Rules Build $e^t$, Photons, and SVH ${}_3F_2$ (Explaining Section 3.6)

In Parts 2–4, we started with a rational function of **$x$** and found its series. Section 3.6 flips the mirror: **start by inventing a simple fraction rule $r(m) = c_m / c_{m-1}$ for how to build each new coefficient from the previous one** (starting at $c_0 = 1$), and watch classic functions appear automatically:

- **Rule `r(m) = 1`:** $1 \to 1 \to 1 \to 1 \to \cdots$ builds $\frac{1}{1 - t} = {}_1F_0(1;\thinspace -;\thinspace t)$ (also the single-mode **thermal photon partition function** $Z(q)$ in physics).
- **Rule `r(m) = 1/m`:** $1 \to 1 \to \frac{1}{2} \to \frac{1}{6} \to \frac{1}{24} \to \cdots$ builds **Euler's $e^t = {}_0F_0(-;\thinspace -;\thinspace t)$**.
- **Rule `r(m) = m/(m + 1)`:** $1 \to \frac{1}{2} \to \frac{1}{3} \to \frac{1}{4} \to \cdots$ builds **$-\frac{\ln(1 - t)}{t} = {}_2F_1(1, 1;\thinspace 2;\thinspace t)$**.
- **SVH's Rank-3 Rule:** Multiply three shifted fractions over $m^3$: $r(m) = \frac{(m - 1/3)(m - 1/12)(m + 5/12)}{m^3} = 1 - \frac{7}{48m^2} + \frac{5}{432m^3}$.

### Check the Very First Number `187/216` by Hand in 10 Seconds

Plug $m = 1$ into those three parentheses (zero advanced math needed):

$$
b_1 = \left(1 - \frac{1}{3}\right)\left(1 - \frac{1}{12}\right)\left(1 + \frac{5}{12}\right) = \frac{2}{3} \times \frac{11}{12} \times \frac{17}{12} = \frac{374}{432} = \frac{187}{216} \approx 0.86574.
$$

Look at the three fractions we just multiplied: **$\frac{2}{3}$, $\frac{11}{12}$, and $\frac{17}{12}$**. Those three exact numbers are **literally the three parameters inside Box 1** of SVH's ${}_3F_2\left(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t\right)$.

And what is the green shaded corridor in Figure 3.5 telling us? Compare the non-constant part of SVH's series ($G(t) - 1$) against a pure geometric photon counter ($\mu(t) = \frac{t}{1 - t} = t + t^2 + t^3 + \cdots$). Because every coefficient $b_m$ gently glides downward from $b_1 = \frac{187}{216} \approx 0.8657$ toward $K \approx 0.7892$, the ratio $\frac{G(t) - 1}{\mu(t)}$ stays **trapped inside the narrow corridor between `78.92%` and `86.57%`** for every single number $t$ between $0$ and $1$.

![Figure 3.5 — Rational index-ratio fingerprints and sharp Planck corridor bounds for SVH 3F2](../figures/fig_28_index_ratio_bridge_to_3F2_and_planck_bounds.svg)

---

## Part 7 — Four High-School Warmup Exercises (Click to Reveal Worked Solutions)

<details>
<summary><strong>Warmup 1.</strong> Compute the rising factorial (4)<sub>3</sub> and simplify (5)<sub>3</sub> / (4)<sub>3</sub> using the Domino Cancellation Trick.</summary>

- **Step 1:** Start at $4$ and take $3$ steps upward: $(4)_3 = 4 \cdot 5 \cdot 6 = 120$.
- **Step 2:** Write $(5)_3 = 5 \cdot 6 \cdot 7$, so $\frac{(5)_3}{(4)_3} = \frac{5 \cdot 6 \cdot 7}{4 \cdot 5 \cdot 6} = \frac{7}{4} = 1 + \frac{3}{4}$ (matching $1 + \frac{n}{c}$ with $n = 3, c = 4$).

</details>

<details>
<summary><strong>Warmup 2.</strong> Rewrite <em>g</em>(<em>x</em>) = 1 / (3 − <em>x</em>) in <sub>1</sub><em>F</em><sub>0</sub> hypergeometric form, find its safe-zone radius, and verify the first 4 terms at <em>x</em> = 1.</summary>

- **Step 1:** Factor $3$ out of $(3 - x)$ to put $1$ in front: $\frac{1}{3 - x} = \frac{1}{3(1 - x/3)} = \frac{1}{3} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{3}\right)$.
- **Step 2:** Safe zone requires $\lvert x/3 \rvert \lt 1 \implies \lvert x \rvert \lt 3$ (vertical pole wall sits at $x = 3$).
- **Step 3:** At $x = 1$, exact value is $\frac{1}{3 - 1} = 0.5$. First 4 terms: $\frac{1}{3}\left(1 + \frac{1}{3} + \frac{1}{9} + \frac{1}{27}\right) = \frac{40}{81} \approx 0.49383$, already within $0.0062$ of $0.5$.

</details>

<details>
<summary><strong>Warmup 3.</strong> Use the Heaviside finger cover-up trick to turn 5 / [(<em>x</em> − 1)(<em>x</em> + 4)] into two <sub>1</sub><em>F</em><sub>0</sub> blocks, and state which pole pops the convergence bubble first.</summary>

- **Step 1 (Cover-up):** Cover $(x - 1)$ and plug in $x = 1 \implies K_1 = \frac{5}{1 + 4} = 1$. Cover $(x + 4)$ and plug in $x = -4 \implies K_2 = \frac{5}{-4 - 1} = -1$.
- **Step 2 (Factor out each pole):** $\frac{1}{x - 1} - \frac{1}{x + 4} = -\frac{1}{1 - x} - \frac{1}{4(1 + x/4)} = -{}_1F_0(1;\thinspace -;\thinspace x) - \frac{1}{4}\thinspace{}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{4}\right)$.
- **Step 3 (Bubble radius):** The two poles sit at $x = 1$ (distance $1$) and $x = -4$ (distance $4$). The bubble hits $x = 1$ first, so the combined series converges strictly on $\lvert x \rvert \lt 1$.

</details>

<details>
<summary><strong>Warmup 4.</strong> Apply the <em>H</em> = 1 Argand filter [<em>F</em>(+<em>t</em>) − <em>F</em>(−<em>t</em>)] / 2 to Euler's <em>e</em><sup><em>t</em></sup> = 1 + <em>t</em> + <em>t</em><sup>2</sup>/2! + <em>t</em><sup>3</sup>/3! + ... What classic Precalculus function pops out?</summary>

- **Answer:** Subtracting $e^{-t} = 1 - t + \frac{t^2}{2!} - \frac{t^3}{3!} + \cdots$ from $e^t$ cancels every even power ($1, t^2/2!, t^4/4!, \dots$) and doubles every odd power, so dividing by $2$ gives $\frac{e^t - e^{-t}}{2} = t + \frac{t^3}{3!} + \frac{t^5}{5!} + \cdots = \sinh(t)$, the **hyperbolic sine** function. Adding them instead ($\frac{e^t + e^{-t}}{2}$) keeps the even powers and produces $\cosh(t)$.

</details>

---

## Chapter 3 on One Index Card

| When You See... | Remember This Plain-English Translation |
| :--- | :--- |
| $(a)_n$ | Start at $a$ and multiply upward by $+1$ for $n$ steps (rising factorial) |
| `;` and `−` inside ${}_pF_q(\dots;\thinspace \dots;\thinspace z)$ | Semicolons separate `[Upstairs ; Downstairs ; Variable]`; a dash `−` means "empty box" |
| $\frac{1}{x - p}$ inside $\lvert x \rvert \lt \lvert p \rvert$ | Factor out $-p$ to get $-\frac{1}{p} \cdot {}_1F_0(1;\thinspace -;\thinspace x/p)$ (inner bubble series) |
| $\frac{1}{x - p}$ outside $\lvert x \rvert \gt \lvert p \rvert$ | Factor out $x$ to get $\frac{1}{x} \cdot {}_1F_0(1;\thinspace -;\thinspace p/x)$ (outer infinity series) |
| Multiple poles $(x - p_1)(x - p_2)$ | Use partial fractions; your convergence bubble stops at whichever pole is **closest to $0$** (including invisible complex poles like $\pm i$) |
| $H$-Harmonic Clock Filter $\frac{L - S}{2}$ | Rotating around $H$ clock directions cancels everything except powers $H, 3H, 5H, \dots$ |
| Ratio rule $r(m) = c_m / c_{m-1}$ | Any fraction of the step number $m$ builds a hypergeometric series backwards (giving $e^t$, $\ln$, and SVH ${}_3F_2$) |

> **Ready for the Full Formal Proofs & All 11 Classifications?** Jump directly into [**Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression**](../chapters/Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md), or watch Mode 4 build these series live in real time inside our [**3D Argand Clock Harmonics Studio**](../Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/SVH_3D_Argand_Clock_Harmonics_360.html).

---

*Originality & IP Status: 17 U.S.C. § 102(b) Cleared — 100% original SVH high-school companion pedagogy built on standard uncopyrightable mathematical facts (rising factorials, geometric series, partial fractions, and roots-of-unity averages); reuses verified SVH figures `fig_24`–`fig_28`.*
