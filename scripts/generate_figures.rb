#!/usr/bin/env ruby
# frozen_string_literal: true
# Reproducible Vector Figure Generator for SVH GitHub Textbook — Chapter 1
# Produces 7 mathematically exact, GitHub light/dark-mode safe SVG figures covering:
#   1.1  Q(x) = (x^2 - 2x - 15)/(x^2 - 4x - 5): Quadratic locks + Cartesian multi-tangent graph
#   1.2  Q(x) -> g(x) = 1 + 2/(x + 1): Adjusted 12 : 60 Argand clock (72 outer sixth-ticks) + Bezel-Barrier Tangents
#   1.3  g(z) = 1 + 2/(z + 1): Concentric Mobius circles + Apollonius circles with explicit circle tangents
#   1.4  Classic R(x) = (x^2 - 9)/(x^2 - x - 6): Cartesian multi-tangent graph + 12 : 72 (48-tick) clock
#   1.5  Newsvendor phi(x) = x/(x + 1): Cartesian 3-tangent graph + 12 : 72 Argand circle with Bezel-Barrier Tangents
#   1.6  Universal ANY rational fraction f(z) = (az + b)/(cz + d): Apollonius + Pole-Asymptote + 1:k conjugacy
#   1.7  Concentric Mobius images & 400-circle 6-fold fractal seated inside the 12 : 72 Argand clock
# Zero external dependencies; runs natively on macOS /usr/bin/ruby.

require "fileutils"

ROOT = File.expand_path("..", __dir__)
FIG_DIR = File.join(ROOT, "figures")
FileUtils.mkdir_p(FIG_DIR)

def fmt(v)
  format("%.2f", v)
end

def polyline_path(points)
  return "" if points.empty?
  cmds = ["M #{fmt(points[0][0])} #{fmt(points[0][1])}"]
  points[1..].each { |x, y| cmds << "L #{fmt(x)} #{fmt(y)}" }
  cmds.join(" ")
end

# Draws an explicit tangent line segment on a circle at clockwise-from-12 angle `deg`
def clock_rim_tangent(cx, cy, r, deg, half_len, color, width = 2.0)
  a = deg * Math::PI / 180.0
  px = cx + r * Math.sin(a)
  py = cy - r * Math.cos(a)
  # Unit tangent vector clockwise along circle: (cos a, sin a)
  tx = Math.cos(a)
  ty = Math.sin(a)
  x1 = px - half_len * tx; y1 = py - half_len * ty
  x2 = px + half_len * tx; y2 = py + half_len * ty
  "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{color}' stroke-width='#{width}' stroke-dasharray='4 2.5'/>"
end

# Draws an explicit tangent line segment on a standard math circle at counterclockwise angle `deg`
def math_circle_tangent(cx, cy, r, deg, half_len, color, width = 1.9)
  a = deg * Math::PI / 180.0
  px = cx + r * Math.cos(a)
  py = cy - r * Math.sin(a)
  # Unit tangent vector (-sin a, -cos a) in SVG coords
  tx = -Math.sin(a)
  ty = -Math.cos(a)
  x1 = px - half_len * tx; y1 = py - half_len * ty
  x2 = px + half_len * tx; y2 = py + half_len * ty
  "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{color}' stroke-width='#{width}' stroke-dasharray='4 2.5'/>"
end

# ==============================================================================
# FIGURE 1.1 — Q(x) = (x^2 - 2x - 15)/(x^2 - 4x - 5): Locks & 3 Tangent Lines
# ==============================================================================
def build_fig_01
  # Left panel: x in [-4.0, 6.5], y in [-18, 16]
  l_x0 = 66.0; l_x1 = 448.0; l_y0 = 114.0; l_y1 = 426.0
  sx = ->(x) { l_x0 + (x + 4.0) / 10.5 * (l_x1 - l_x0) }
  sy = ->(y) { l_y1 - (y + 18.0) / 34.0 * (l_y1 - l_y0) }

  p_num = (-3.8..6.3).step(0.08).map do |x|
    y = x * x - 2.0 * x - 15.0
    (y >= -18.0 && y <= 16.0) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  p_den = (-2.8..6.3).step(0.08).map do |x|
    y = x * x - 4.0 * x - 5.0
    (y >= -18.0 && y <= 16.0) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  # Auxiliary difference-of-squares check y_aux = x^2 - 1 = (x-1)(x+1)
  p_aux = (-4.0..4.1).step(0.08).map do |x|
    y = x * x - 1.0
    (y >= -18.0 && y <= 16.0) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  # GCD lines:
  # y_aux - y_den = 4(x + 1) -> locks pole x = -1
  p_pole_gcd = [[-4.0, -12.0], [3.0, 16.0]].map { |x, y| [sx.call(x), sy.call(y)] }
  # y_num - y_den = 2(x - 5) -> locks hole x = 5
  p_hole_gcd = [[-4.0, -18.0], [6.5, 3.0]].map { |x, y| [sx.call(x), sy.call(y)] }

  # Right panel: g(x) = 1 + 2/(x + 1), x in [-4.5, 6.8], y in [-2.2, 4.4]
  r_x0 = 538.0; r_x1 = 938.0; r_y0 = 114.0; r_y1 = 426.0
  tx = ->(x) { r_x0 + (x + 4.5) / 11.3 * (r_x1 - r_x0) }
  ty = ->(y) { r_y1 - (y + 2.2) / 6.6 * (r_y1 - r_y0) }

  hyp_left = (-4.5..-1.625).step(0.04).map do |x|
    y = 1.0 + 2.0 / (x + 1.0)
    (y >= -2.2 && y <= 4.4) ? [tx.call(x), ty.call(y)] : nil
  end.compact
  hyp_right = (-0.41..6.7).step(0.04).map do |x|
    y = 1.0 + 2.0 / (x + 1.0)
    (y >= -2.2 && y <= 4.4) ? [tx.call(x), ty.call(y)] : nil
  end.compact

  # Secant h = 1 through (0, 3) and (1, 2): y = 3 - x
  sec_pts = [[-0.6, 3.6], [3.2, -0.2]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Tangent T_0 at x = 0: y = 3 - 2x
  t0_pts = [[-0.65, 4.3], [2.4, -1.8]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Tangent T_1 at x = 1: y = 2.5 - 0.5x (hits x-axis right at hole x = 5!)
  t1_pts = [[-0.6, 2.8], [6.4, -0.7]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Tangent T_3 at x = 3: y = 1.875 - 0.125x
  t3_pts = [[0.2, 1.85], [6.6, 1.05]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Fixed-point line y = x
  diag_pts = [[-2.2, -2.2], [4.3, 4.3]].map { |x, y| [tx.call(x), ty.call(y)] }

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 520" width="980" height="520" role="img" aria-label="Factoring Q(x) = (x^2 - 2x - 15)/(x^2 - 4x - 5) with Euclidean locks and plotting g(x) = 1 + 2/(x + 1) with three exact tangent lines">
      <rect width="980" height="520" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.1 — Worked Guide: Factoring Q(x) = (x² − 2x − 15)/(x² − 4x − 5) &amp; Multi-Tangent Graph</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Euclidean subtractions lock hole x = 5 and pole x = −1. Right: Reduced g(x) = 1 + 2/(x + 1) with three exact tangent lines T₀, T₁, T₃.</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="444" height="426" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Quadratic Factoring &amp; Dual Euclidean GCD Locks</text>

      <rect x="#{fmt(l_x0)}" y="#{fmt(l_y0)}" width="#{fmt(l_x1 - l_x0)}" height="#{fmt(l_y1 - l_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[-3, -1, 1, 3, 5].map { |xv| "<line x1='#{fmt(sx.call(xv))}' y1='#{fmt(l_y0)}' x2='#{fmt(sx.call(xv))}' y2='#{fmt(l_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-15, -10, -5, 0, 5, 10].map { |yv| "<line x1='#{fmt(l_x0)}' y1='#{fmt(sy.call(yv))}' x2='#{fmt(l_x1)}' y2='#{fmt(sy.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(sx.call(0))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(0))}" y2="#{fmt(l_y1)}" stroke="#64748b" stroke-width="1.4"/>

      #{[-3, -1, 0, 3, 5].map { |xv| "<text x='#{fmt(sx.call(xv))}' y='#{fmt(l_y1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[-15, -5, 0, 10].map { |yv| "<text x='#{fmt(l_x0 - 6)}' y='#{fmt(sy.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{yv}</text>" }.join("\n      ")}

      <!-- Curves -->
      <path d="#{polyline_path(p_aux)}" fill="none" stroke="#8b5cf6" stroke-width="1.7" stroke-dasharray="4 3"/>
      <path d="#{polyline_path(p_num)}" fill="none" stroke="#0284c7" stroke-width="2.4"/>
      <path d="#{polyline_path(p_den)}" fill="none" stroke="#059669" stroke-width="2.4"/>
      <path d="#{polyline_path(p_pole_gcd)}" fill="none" stroke="#be123c" stroke-width="2.1" stroke-dasharray="6 4"/>
      <path d="#{polyline_path(p_hole_gcd)}" fill="none" stroke="#d97706" stroke-width="2.0" stroke-dasharray="5 3"/>

      <!-- Root dots: Zero -3, Pole -1, Hole +5 -->
      <circle cx="#{fmt(sx.call(-3))}" cy="#{fmt(sy.call(0))}" r="5" fill="#0284c7" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(sx.call(-1))}" cy="#{fmt(sy.call(0))}" r="6.2" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(sx.call(5))}" cy="#{fmt(sy.call(0))}" r="6" fill="#ffffff" stroke="#d97706" stroke-width="2.5"/>

      <!-- Clean Left Callouts strictly in whitespace -->
      <rect x="74" y="120" width="150" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="149" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#be123c">Pole Lock: 4(x + 1)</text>

      <rect x="292" y="120" width="148" height="22" rx="6" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="366" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#b45309">Hole Lock: 2(x − 5)</text>

      <line x1="#{fmt(sx.call(-1))}" y1="#{fmt(sy.call(0) + 7)}" x2="146" y2="338" stroke="#be123c" stroke-width="1.2"/>
      <rect x="74" y="338" width="128" height="32" rx="7" fill="#fff1f2" stroke="#be123c" stroke-width="1.1"/>
      <text x="138" y="352" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" font-weight="700" fill="#be123c">Pole Root x = −1</text>
      <text x="138" y="365" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" fill="#881337">Den &amp; (x²−1) cross</text>

      <line x1="#{fmt(sx.call(5))}" y1="#{fmt(sy.call(0) - 7)}" x2="352" y2="212" stroke="#d97706" stroke-width="1.2"/>
      <rect x="290" y="186" width="134" height="26" rx="6" fill="#fffbeb" stroke="#d97706" stroke-width="1.1"/>
      <text x="357" y="203" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" font-weight="700" fill="#b45309">Canceled Hole x = 5</text>

      <rect x="296" y="388" width="144" height="32" rx="6" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="368" y="401" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0369a1">Num: (x−5)(x+3)</text>
      <text x="368" y="414" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#047857">Den: (x−5)(x+1)</text>

      <!-- Bottom Left Arithmetic-to-Algebra Bridge Bar -->
      <rect x="40" y="450" width="412" height="36" rx="9" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="1"/>
      <text x="246" y="465" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#0f172a">Basic Fraction: 15/25 = 3/5, 5/3 = 1 + 2/3</text>
      <text x="246" y="479" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#0369a1">Algebraic Twin: Q(x) → g(x) = (x+3)/(x+1) = 1 + 2/(x+1)</text>

      <!-- RIGHT PANEL -->
      <rect x="492" y="72" width="464" height="426" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="510" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B. Curve g(x) = 1 + 2/(x + 1) &amp; Three Exact Tangent Lines</text>

      <rect x="#{fmt(r_x0)}" y="#{fmt(r_y0)}" width="#{fmt(r_x1 - r_x0)}" height="#{fmt(r_y1 - r_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[-4, -2, -1, 0, 1, 3, 5].map { |xv| "<line x1='#{fmt(tx.call(xv))}' y1='#{fmt(r_y0)}' x2='#{fmt(tx.call(xv))}' y2='#{fmt(r_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-2, -1, 0, 1, 2, 3, 4].map { |yv| "<line x1='#{fmt(r_x0)}' y1='#{fmt(ty.call(yv))}' x2='#{fmt(r_x1)}' y2='#{fmt(ty.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(r_x0)}" y1="#{fmt(ty.call(0))}" x2="#{fmt(r_x1)}" y2="#{fmt(ty.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(tx.call(0))}" y1="#{fmt(r_y0)}" x2="#{fmt(tx.call(0))}" y2="#{fmt(r_y1)}" stroke="#64748b" stroke-width="1.4"/>

      #{[-4, -1, 0, 1, 3, 5].map { |xv| "<text x='#{fmt(tx.call(xv))}' y='#{fmt(r_y1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[-2, 0, 1, 2, 3, 4].map { |yv| "<text x='#{fmt(r_x0 - 6)}' y='#{fmt(ty.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{yv}</text>" }.join("\n      ")}

      <!-- Asymptotes and y = x fixed-point diagonal -->
      <line x1="#{fmt(tx.call(-1))}" y1="#{fmt(r_y0)}" x2="#{fmt(tx.call(-1))}" y2="#{fmt(r_y1)}" stroke="#be123c" stroke-width="1.7" stroke-dasharray="6 4"/>
      <line x1="#{fmt(r_x0)}" y1="#{fmt(ty.call(1))}" x2="#{fmt(r_x1)}" y2="#{fmt(ty.call(1))}" stroke="#059669" stroke-width="1.7" stroke-dasharray="6 4"/>
      <path d="#{polyline_path(diag_pts)}" fill="none" stroke="#94a3b8" stroke-width="1.2" stroke-dasharray="4 4"/>

      <!-- Hyperbola -->
      <path d="#{polyline_path(hyp_left)}" fill="none" stroke="#0284c7" stroke-width="2.7"/>
      <path d="#{polyline_path(hyp_right)}" fill="none" stroke="#0284c7" stroke-width="2.7"/>

      <!-- Secant + 3 Exact Tangent Lines -->
      <path d="#{polyline_path(sec_pts)}" fill="none" stroke="#d97706" stroke-width="1.7" stroke-dasharray="4 3"/>
      <path d="#{polyline_path(t0_pts)}" fill="none" stroke="#be123c" stroke-width="2.5"/>
      <path d="#{polyline_path(t1_pts)}" fill="none" stroke="#0369a1" stroke-width="2.1" stroke-dasharray="6 3"/>
      <path d="#{polyline_path(t3_pts)}" fill="none" stroke="#059669" stroke-width="2.0" stroke-dasharray="5 3"/>

      <!-- Key Points -->
      <circle cx="#{fmt(tx.call(-Math.sqrt(3)))}" cy="#{fmt(ty.call(-Math.sqrt(3)))}" r="4.3" fill="#7c3aed" stroke="#ffffff" stroke-width="1.4"/>
      <circle cx="#{fmt(tx.call(Math.sqrt(3)))}" cy="#{fmt(ty.call(Math.sqrt(3)))}" r="4.3" fill="#7c3aed" stroke="#ffffff" stroke-width="1.4"/>
      <circle cx="#{fmt(tx.call(0.0))}" cy="#{fmt(ty.call(3.0))}" r="6" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(tx.call(1.0))}" cy="#{fmt(ty.call(2.0))}" r="5.2" fill="#0369a1" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(tx.call(3.0))}" cy="#{fmt(ty.call(1.5))}" r="5" fill="#059669" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(tx.call(5.0))}" cy="#{fmt(ty.call(4.0 / 3.0))}" r="5.5" fill="#ffffff" stroke="#0f172a" stroke-width="2.3"/>

      <!-- Clean Right Callouts -->
      <rect x="544" y="120" width="84" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="586" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#be123c">Pole x = −1</text>

      <rect x="720" y="120" width="212" height="50" rx="7" fill="#fff1f2" stroke="#be123c" stroke-width="1.2"/>
      <text x="826" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#be123c">T₀ at (0,3): y = 3 − 2x (g′=−2)</text>
      <text x="826" y="149" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0369a1">T₁ at (1,2): y = 2.5−.5x (g′=−.5)</text>
      <text x="826" y="163" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#047857">T₃ at (3,1.5): g′(3) = −0.125</text>
      <line x1="#{fmt(tx.call(0.0) + 6)}" y1="#{fmt(ty.call(3.0) - 3)}" x2="720" y2="142" stroke="#be123c" stroke-width="1.2"/>

      <!-- Hole callout -->
      <line x1="#{fmt(tx.call(5.0))}" y1="#{fmt(ty.call(4.0 / 3.0) - 7)}" x2="862" y2="214" stroke="#0f172a" stroke-width="1.2"/>
      <rect x="782" y="188" width="148" height="26" rx="6" fill="#f8fafc" stroke="#0f172a" stroke-width="1"/>
      <text x="856" y="205" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#0f172a">Hole (5, 4/3) · 0/0</text>

      <!-- Asymptote tag -->
      <rect x="544" y="216" width="84" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="586" y="231" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#047857">Asym. y = 1</text>

      <!-- Fixed points & T1 x-intercept note -->
      <rect x="544" y="392" width="124" height="24" rx="6" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="606" y="408" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#6d28d9">z₋ = −√3 ≈ −1.73</text>

      <rect x="752" y="384" width="180" height="34" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="842" y="399" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#92400e">Fixed z₊ = +√3 ≈ +1.73</text>
      <text x="842" y="412" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" fill="#78350f">T₁ hits x-axis at hole x = 5</text>

      <!-- Bottom Right Derivative Bar -->
      <rect x="510" y="450" width="428" height="36" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="724" y="465" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#065f46">g′(x) = lim(h→0) [g(x+h)−g(x)]/h = −2/(x + 1)²</text>
      <text x="724" y="479" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" fill="#047857">g″(x) = +4/(x + 1)³ &gt; 0 for x &gt; −1 (curve concave up above tangents)</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_01_qx_basic_fractions_and_cartesian_tangents.svg"), svg)
end

# ==============================================================================
# FIGURE 1.2 — Calibrated 12 : 60 Argand Clock for Q(x) (72 Outer Sixth-Ticks)
# ==============================================================================
def build_fig_02
  cx = 248.0; cy = 294.0; r_out = 150.0; r_in = 100.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  # 72 outer sixth-hour ticks (5 deg each, Δh = 1/6) -> lands 4/3 (40°), 1.5 (45°), 5/3 (50°), 2 (60°), 3 (90°) cleanly!
  outer_ticks = (0...72).map do |i|
    deg = i * 5.0
    is_hr = (i % 6 == 0)
    is_half = (i % 3 == 0)
    r1 = is_hr ? r_out - 9 : (is_half ? r_out - 6.5 : r_out - 4.0)
    r2 = is_hr ? r_out + 5 : r_out + 2.5
    x1, y1 = pt.call(deg, r1); x2, y2 = pt.call(deg, r2)
    col = is_hr ? "#0369a1" : "#94a3b8"
    w = is_hr ? 1.8 : 0.9
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{col}' stroke-width='#{w}'/>"
  end.join("\n      ")

  # 60 inner 1:5 ticks (6 deg each, Δn = 1) along inner ring
  inner_ticks = (0...60).map do |i|
    deg = i * 6.0
    is_five = (i % 5 == 0)
    x1, y1 = pt.call(deg, is_five ? r_in - 5.5 : r_in - 3.0)
    x2, y2 = pt.call(deg, is_five ? r_in + 3.5 : r_in + 1.5)
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{is_five ? '#059669' : '#a7f3d0'}' stroke-width='#{is_five ? 1.4 : 0.8}'/>"
  end.join("\n      ")

  # Inner 1:5 fraction badges (12/60, 1/5, 2/10, 3/15, ..., 11/55)
  inner_badges = [
    [0, "12/60"], [100, "3/15"], [120, "4/20"], [150, "5/25"],
    [180, "6/30"], [210, "7/35"], [240, "8/40"], [270, "9/45"],
    [300, "10/50"], [330, "11/55"]
  ].map do |deg, lbl|
    bx, by = pt.call(deg, 125.0)
    w = lbl.length >= 5 ? 36 : 30
    "<rect x='#{fmt(bx - w / 2.0)}' y='#{fmt(by - 7.5)}' width='#{w}' height='15' rx='4' fill='#ffffff' fill-opacity='0.96' stroke='#e2e8f0' stroke-width='0.7'/>" \
    "<text x='#{fmt(bx)}' y='#{fmt(by + 3.2)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='8.7' font-weight='700' fill='#334155'>#{lbl}</text>"
  end.join("\n      ")

  p0 = pt.call(0, r_out)
  p30 = pt.call(30, r_out); p30i = pt.call(30, r_in)
  p40 = pt.call(40, r_out) # Hole g(5)=4/3 (tick #8 of 72!)
  p45 = pt.call(45, r_out) # g(3)=1.5 (tick #9)
  p60 = pt.call(60, r_out); p60i = pt.call(60, r_in) # g(1)=2 (2/10)
  p72 = pt.call(72.43, r_out) # Isometric ring g(sqrt(2)-1)=2.414
  p90 = pt.call(90, r_out); p90i = pt.call(90, r_in) # Flagship origin g(0)=3 (3/15!)
  p150 = pt.call(150, r_out) # g(-0.5)=5 (5/25)
  p180 = pt.call(180, r_out)
  p270 = pt.call(270, r_out)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 540" width="980" height="540" role="img" aria-label="Calibrated 12 to 60 Argand clock for Q(x) with 72 outer sixth-ticks, 60 inner 1 to 5 units, and explicit Bezel-Barrier Tangent lines">
      <rect width="980" height="540" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.2 — Calibrated 12 : 60 Argand Clock for Q(x): 72 Outer Sixth-Ticks &amp; Bezel-Barrier Tangents</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Multiplier k = 5 locks inner 5·g(x) (60 units, 6°) to outer g(x) (12 hours, 72 sixth-ticks at 5°). Dashed border lines show exact circle tangents.</text>

      <!-- Main Wheel Canvas -->
      <rect x="24" y="72" width="676" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>

      <!-- Outer / Inner rings -->
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_out + 10)}" fill="none" stroke="rgba(2,132,199,0.10)" stroke-width="14"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_out)}" fill="#ffffff" stroke="#0284c7" stroke-width="2.4"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_in)}" fill="rgba(5,150,105,0.035)" stroke="#059669" stroke-width="1.8" stroke-dasharray="5 4"/>
      <line x1="#{fmt(cx - r_out - 6)}" y1="#{fmt(cy)}" x2="#{fmt(cx + r_out + 6)}" y2="#{fmt(cy)}" stroke="#e2e8f0" stroke-width="1.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy - r_out - 6)}" x2="#{fmt(cx)}" y2="#{fmt(cy + r_out + 6)}" stroke="#e2e8f0" stroke-width="1.2"/>

      <!-- 72 outer ticks & 60 inner ticks -->
      #{outer_ticks}
      #{inner_ticks}

      <!-- EXPLICIT BEZEL-BARRIER TANGENT LINES orthogonal to flagship spokes -->
      #{clock_rim_tangent(cx, cy, r_out, 40.0, 26.0, "#475569", 1.7)}
      #{clock_rim_tangent(cx, cy, r_out, 60.0, 28.0, "#0369a1", 1.9)}
      #{clock_rim_tangent(cx, cy, r_out, 90.0, 38.0, "#be123c", 2.4)}

      <!-- Spokes -->
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p0[0])}" y2="#{fmt(p0[1])}" stroke="#64748b" stroke-width="1.5"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p30[0])}" y2="#{fmt(p30[1])}" stroke="#059669" stroke-width="1.7"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p40[0])}" y2="#{fmt(p40[1])}" stroke="#475569" stroke-width="1.4" stroke-dasharray="3 3"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p60[0])}" y2="#{fmt(p60[1])}" stroke="#0284c7" stroke-width="2.1"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p72[0])}" y2="#{fmt(p72[1])}" stroke="#7c3aed" stroke-width="1.8" stroke-dasharray="4 2.5"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#be123c" stroke-width="3.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p150[0])}" y2="#{fmt(p150[1])}" stroke="#d97706" stroke-width="1.9"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4.8" fill="#0f172a"/>

      <!-- Inner 1:5 badges -->
      #{inner_badges}

      <!-- Center badge -->
      <rect x="#{fmt(cx - 56)}" y="#{fmt(cy - 18)}" width="112" height="36" rx="8" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="1"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 3)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#0369a1">Outer: g(x) [12]</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 11)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#047857">Inner: 5·g(x) [60]</text>

      <!-- Spoke dots -->
      <circle cx="#{fmt(p0[0])}" cy="#{fmt(p0[1])}" r="5.3" fill="#0f172a" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p30[0])}" cy="#{fmt(p30[1])}" r="5.3" fill="#059669" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p30i[0])}" cy="#{fmt(p30i[1])}" r="3.4" fill="#059669"/>
      <circle cx="#{fmt(p40[0])}" cy="#{fmt(p40[1])}" r="5.5" fill="#ffffff" stroke="#0f172a" stroke-width="2.2"/>
      <circle cx="#{fmt(p60[0])}" cy="#{fmt(p60[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p60i[0])}" cy="#{fmt(p60i[1])}" r="3.5" fill="#0284c7"/>
      <circle cx="#{fmt(p72[0])}" cy="#{fmt(p72[1])}" r="5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p90[0])}" cy="#{fmt(p90[1])}" r="6.8" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(p90i[0])}" cy="#{fmt(p90i[1])}" r="4.5" fill="#be123c"/>
      <circle cx="#{fmt(p150[0])}" cy="#{fmt(p150[1])}" r="5.2" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p180[0])}" cy="#{fmt(p180[1])}" r="4.5" fill="#64748b"/>
      <circle cx="#{fmt(p270[0])}" cy="#{fmt(p270[1])}" r="4.5" fill="#64748b"/>

      <!-- Top 0° callout pill -->
      <rect x="94" y="86" width="308" height="28" rx="7" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="248" y="104" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#0f172a">0° (12/60) · x = −3 → g = 0 (0) · g′ = −0.5</text>

      <!-- Bottom & Left labels -->
      <text x="#{fmt(cx)}" y="478" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#475569">180° · 6 / 30 (x = −0.6 → g′ = −12.5)</text>
      <text x="76" y="#{fmt(cy + 4)}" text-anchor="end" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#475569">9 / 45</text>

      <!-- Right-Side Spoke Callout Stack inside Canvas (x: 444..686) -->
      <polyline points="#{fmt(p30[0] + 6)},#{fmt(p30[1] - 4)} 414,116 442,116" fill="none" stroke="#059669" stroke-width="1.3"/>
      <rect x="442" y="98" width="244" height="36" rx="8" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="454" y="114" font-family="Avenir Next, sans-serif" font-size="10.3" font-weight="700" fill="#047857">30° (1/5) · x → ∞  ⇒  g = 1 (5)</text>
      <text x="454" y="128" font-family="SF Mono, monospace" font-size="9.3" fill="#065f46">g′(∞) = 0  (asymptote, tick #6)</text>

      <polyline points="#{fmt(p40[0] + 7)},#{fmt(p40[1] - 2)} 422,162 442,162" fill="none" stroke="#475569" stroke-width="1.2" stroke-dasharray="3 2"/>
      <rect x="442" y="144" width="244" height="36" rx="8" fill="#f8fafc" stroke="#94a3b8" stroke-width="1.1"/>
      <text x="454" y="160" font-family="Avenir Next, sans-serif" font-size="10.3" font-weight="700" fill="#0f172a">40° Hole · x = 5 ⇒ g = 4/3 (6.67)</text>
      <text x="454" y="174" font-family="SF Mono, monospace" font-size="9.3" fill="#475569">g′(5) = −1/18  (exact tick #8)</text>

      <polyline points="#{fmt(p60[0] + 7)},#{fmt(p60[1] + 2)} 424,208 442,208" fill="none" stroke="#0284c7" stroke-width="1.4"/>
      <rect x="442" y="190" width="244" height="36" rx="8" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.1"/>
      <text x="454" y="206" font-family="Avenir Next, sans-serif" font-size="10.3" font-weight="700" fill="#0369a1">60° (2/10) · x = 1 ⇒ g = 2 (10)</text>
      <text x="454" y="220" font-family="SF Mono, monospace" font-size="9.3" fill="#0c4a6e">g′(1) = −0.50 (bezel-barrier tan)</text>

      <polyline points="#{fmt(p72[0] + 6)},#{fmt(p72[1] + 2)} 424,254 442,254" fill="none" stroke="#7c3aed" stroke-width="1.3" stroke-dasharray="3 2"/>
      <rect x="442" y="236" width="244" height="36" rx="8" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1.1"/>
      <text x="454" y="252" font-family="Avenir Next, sans-serif" font-size="10.3" font-weight="700" fill="#6d28d9">72.4° · x = √2−1 ⇒ g = 1+√2</text>
      <text x="454" y="266" font-family="SF Mono, monospace" font-size="9.3" fill="#5b21b6">|g′| = 1.00  (exact isometric ring)</text>

      <!-- Flagship 90° Crimson 3/15 -->
      <polyline points="#{fmt(p90[0] + 7)},#{fmt(p90[1])} 426,306 442,306" fill="none" stroke="#be123c" stroke-width="2.0"/>
      <rect x="442" y="282" width="244" height="48" rx="9" fill="#fff1f2" stroke="#be123c" stroke-width="1.6"/>
      <text x="454" y="300" font-family="Avenir Next, sans-serif" font-size="10.8" font-weight="800" fill="#be123c">90° (3 / 15) · x = 0 ⇒ g(0) = 3 (15)</text>
      <text x="454" y="316" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#9f1239">g′(0) = −2.00  (2× stretch + tan)</text>

      <!-- 150° Pole stretch -->
      <polyline points="#{fmt(p150[0] + 6)},#{fmt(p150[1] + 4)} 412,356 442,356" fill="none" stroke="#d97706" stroke-width="1.4"/>
      <rect x="442" y="340" width="244" height="34" rx="8" fill="#fffbeb" stroke="#fcd34d" stroke-width="1.1"/>
      <text x="454" y="355" font-family="Avenir Next, sans-serif" font-size="10.1" font-weight="700" fill="#b45309">150° (5/25) · x=−0.5 ⇒ g=5 (25)</text>
      <text x="454" y="368" font-family="SF Mono, monospace" font-size="9.2" fill="#78350f">g′(−0.5) = −8.00  (8× blow-up)</text>

      <!-- Calibration key box -->
      <rect x="442" y="384" width="244" height="114" rx="10" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.1"/>
      <text x="456" y="405" font-family="Avenir Next, sans-serif" font-size="11.2" font-weight="700" fill="#0f172a">Adjusted 12 : 60 Calibration</text>
      <text x="456" y="423" font-family="SF Mono, monospace" font-size="9.8" fill="#334155">5.0°   = 1 outer sixth-tick (72)</text>
      <text x="456" y="440" font-family="SF Mono, monospace" font-size="9.8" fill="#334155">6.0°   = 1 inner 1:5 unit (60)</text>
      <text x="456" y="457" font-family="SF Mono, monospace" font-size="9.8" fill="#334155">30.0°  = 1 outer hour (5 inner)</text>
      <text x="456" y="474" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#be123c">90.0°  = 3 / 15 origin (red spoke)</text>
      <text x="456" y="490" font-family="SF Mono, monospace" font-size="9.5" fill="#047857">Rule:  n_inner = 5 · h_outer</text>

      <!-- FAR RIGHT COLUMN: 3-Zone Derivative Cards (R_iso = sqrt(2)!) -->
      <rect x="716" y="72" width="240" height="114" rx="12" fill="#ecfdf5" stroke="#059669" stroke-width="1.3"/>
      <text x="732" y="96" font-family="Avenir Next, sans-serif" font-size="12.3" font-weight="700" fill="#047857">Zone 1: Compression</text>
      <text x="732" y="116" font-family="SF Mono, monospace" font-size="11" font-weight="700" fill="#065f46">|x + 1| &gt; √2  ⇒  |g′| &lt; 1</text>
      <text x="732" y="138" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#065f46">Holds x = 1 (|g′| = 0.5), fixed</text>
      <text x="732" y="155" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#065f46">z₊ = √3 (|g′| = 0.27), x = 3</text>
      <text x="732" y="172" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#065f46">(0.125), and hole x = 5 (0.056).</text>

      <rect x="716" y="200" width="240" height="106" rx="12" fill="#f5f3ff" stroke="#7c3aed" stroke-width="1.3"/>
      <text x="732" y="224" font-family="Avenir Next, sans-serif" font-size="12.3" font-weight="700" fill="#6d28d9">Zone 2: Isometric Ring</text>
      <text x="732" y="244" font-family="SF Mono, monospace" font-size="11" font-weight="700" fill="#5b21b6">|x + 1| = √2  ⇒  |g′| = 1</text>
      <text x="732" y="266" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#4c1d95">Radius grows to √|K| = √2 ≈ 1.41.</text>
      <text x="732" y="283" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#4c1d95">Real crossings: x = −1 ± √2.</text>

      <rect x="716" y="320" width="240" height="114" rx="12" fill="#fff1f2" stroke="#be123c" stroke-width="1.3"/>
      <text x="732" y="344" font-family="Avenir Next, sans-serif" font-size="12.3" font-weight="700" fill="#be123c">Zone 3: Pole Blow-Up</text>
      <text x="732" y="364" font-family="SF Mono, monospace" font-size="11" font-weight="700" fill="#881337">|x + 1| &lt; √2  ⇒  |g′| &gt; 1</text>
      <text x="732" y="386" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#881337">Now captures the origin x = 0</text>
      <text x="732" y="403" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#881337">(|g′(0)| = 2×), z₋ = −√3 (3.73×),</text>
      <text x="732" y="420" font-family="Avenir Next, sans-serif" font-size="10.8" fill="#881337">and pole x = −1 shooting to ∞.</text>

      <rect x="716" y="448" width="240" height="70" rx="12" fill="#fffbeb" stroke="#d97706" stroke-width="1.2"/>
      <text x="836" y="471" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="11.2" font-weight="700" fill="#b45309">Why Ticks Shifted 48 → 72</text>
      <text x="836" y="490" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.3" font-weight="700" fill="#78350f">lcm(2, 3) = 6 ticks / hr (5°)</text>
      <text x="836" y="506" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" fill="#92400e">Hits hole 4/3, 3/2, and 5/3 exactly</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_02_qx_adjusted_12_60_argand_clock.svg"), svg)
end

# ==============================================================================
# FIGURE 1.3 — Concentric Mobius & Apollonius Circles + Tangents for g(z)
# ==============================================================================
def build_fig_03
  # Left Panel: Exact w-plane images of |z| = 1, 2, 3, 5, 12 under g(z) = 1 + 2/(z + 1)
  # Plot area x: 46..476 (w=430), y: 112..412 (h=300). Scale = 94 px per unit (isotropic!)
  # Center w = 1.0 at x = 282, y = 262 -> Re in [-1.51, 3.06], Im in [-1.59, 1.59]
  sc = 94.0; ox = 282.0; oy = 262.0
  wx = ->(re) { ox + (re - 1.0) * sc }
  wy = ->(im) { oy - im * sc }

  # Tangent point on |z|=2 circle (center 1/3, r=4/3) at +125 deg (upper-left arc)
  c2x = wx.call(1.0 / 3.0); c2r = (4.0 / 3.0) * sc
  a2 = 125.0 * Math::PI / 180.0
  t2px = c2x + c2r * Math.cos(a2); t2py = oy - c2r * Math.sin(a2)

  # Tangent point on |z|=3 circle (center 0.75, r=0.75) at -55 deg (lower-right arc)
  c3x = wx.call(0.75); c3r = 0.75 * sc
  a3 = -55.0 * Math::PI / 180.0
  t3px = c3x + c3r * Math.cos(a3); t3py = oy - c3r * Math.sin(a3)

  # Right Panel: Apollonius Ratio Circles for g(z) = (z+3)/(z+1): z1 = -3, z2 = -1 (gap 2)
  # Map z=-2 (midpoint) to x=735, y=262; scale 58 px per unit -> z1=-3 at 677, z2=-1 at 793
  ax0 = 735.0; ay = 262.0; asc = 58.0
  ax = ->(re) { ax0 + (re + 2.0) * asc }
  # k=0.5: C = -11/3 = -3.6667 -> x = ax(-3.6667) = 638.33, r = 4/3 * 58 = 77.33
  # k=2.0: C = -1/3  = -0.3333 -> x = ax(-0.3333) = 831.67, r = 77.33
  ap_cx1 = ax.call(-11.0 / 3.0); ap_r = (4.0 / 3.0) * asc
  ap_cx2 = ax.call(-1.0 / 3.0)
  # Point P1 on k=0.5 circle at +125 deg (upper-left) & P2 on k=2.0 circle at +55 deg (upper-right)
  pa1 = 125.0 * Math::PI / 180.0
  p1x = ap_cx1 + ap_r * Math.cos(pa1); p1y = ay - ap_r * Math.sin(pa1)
  pa2 = 55.0 * Math::PI / 180.0
  p2x = ap_cx2 + ap_r * Math.cos(pa2); p2y = ay - ap_r * Math.sin(pa2)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 510" width="980" height="510" role="img" aria-label="Mobius concentric circle images and Apollonius ratio circles with explicit circle tangent lines for g(z) = 1 + 2/(z + 1)">
      <rect width="980" height="510" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.3 — Argand Circles &amp; Circle Tangent Lines on Φ for g(z) = (z + 3)/(z + 1)</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Unit circle |z| = 1 unrolls into Re(w) = 2; concentric images carry orthogonal tangents. Right: Apollonius circles with Bezel-Barrier Tangents.</text>

      <!-- LEFT PANEL: w-PLANE MOBIUS IMAGES + CIRCLE TANGENTS -->
      <rect x="24" y="72" width="474" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Concentric Circle Images |z| = R &amp; Circle Tangent Lines</text>

      <rect x="44" y="112" width="434" height="304" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      <line x1="44" y1="#{fmt(oy)}" x2="478" y2="#{fmt(oy)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(wx.call(0.0))}" y1="112" x2="#{fmt(wx.call(0.0))}" y2="416" stroke="#94a3b8" stroke-width="1.2" stroke-dasharray="3 3"/>
      #{[-1, 0, 1, 2, 3].map { |rv| "<text x='#{fmt(wx.call(rv))}' y='429' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.4' fill='#475569'>#{rv}</text>" }.join("\n      ")}

      <!-- |z|=2 circle: center 1/3, r = 4/3 -->
      <circle cx="#{fmt(c2x)}" cy="#{fmt(oy)}" r="#{fmt(c2r)}" fill="rgba(2,132,199,0.06)" stroke="#0284c7" stroke-width="2.1"/>
      <!-- |z|=3 circle: center 0.75, r = 0.75 -->
      <circle cx="#{fmt(c3x)}" cy="#{fmt(oy)}" r="#{fmt(c3r)}" fill="rgba(5,150,105,0.07)" stroke="#059669" stroke-width="2.1"/>
      <!-- |z|=5 circle: center 11/12, r = 5/12 -->
      <circle cx="#{fmt(wx.call(11.0 / 12.0))}" cy="#{fmt(oy)}" r="#{fmt((5.0 / 12.0) * sc)}" fill="rgba(13,148,136,0.09)" stroke="#0d9488" stroke-width="1.7"/>
      <!-- |z|=12 circle: center 0.986, r = 0.168 -->
      <circle cx="#{fmt(wx.call(0.986))}" cy="#{fmt(oy)}" r="#{fmt(0.168 * sc)}" fill="rgba(124,58,237,0.12)" stroke="#7c3aed" stroke-width="1.7"/>

      <!-- |z|=1 EXACT VERTICAL STRAIGHT LINE Re(w) = 2.0 -->
      <line x1="#{fmt(wx.call(2.0))}" y1="112" x2="#{fmt(wx.call(2.0))}" y2="416" stroke="#be123c" stroke-width="2.6" stroke-dasharray="6 4"/>

      <!-- EXPLICIT CIRCLE TANGENT LINES + radial segments showing 90° orthogonality! -->
      <line x1="#{fmt(c2x)}" y1="#{fmt(oy)}" x2="#{fmt(t2px)}" y2="#{fmt(t2py)}" stroke="#0369a1" stroke-width="1.2" stroke-dasharray="3 2"/>
      #{math_circle_tangent(c2x, oy, c2r, 125.0, 44.0, "#0369a1", 2.3)}
      <circle cx="#{fmt(t2px)}" cy="#{fmt(t2py)}" r="4.5" fill="#0369a1" stroke="#ffffff" stroke-width="1.5"/>

      <line x1="#{fmt(c3x)}" y1="#{fmt(oy)}" x2="#{fmt(t3px)}" y2="#{fmt(t3py)}" stroke="#047857" stroke-width="1.2" stroke-dasharray="3 2"/>
      #{math_circle_tangent(c3x, oy, c3r, -55.0, 38.0, "#047857", 2.2)}
      <circle cx="#{fmt(t3px)}" cy="#{fmt(t3py)}" r="4.5" fill="#047857" stroke="#ffffff" stroke-width="1.5"/>

      <!-- Orbit arcs: 0 -> 3 -> 1.5 -> sqrt(3) -->
      <path d="M #{fmt(wx.call(0.0))} #{fmt(oy)} Q #{fmt(wx.call(1.5))} #{fmt(oy - 72)} #{fmt(wx.call(3.0))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="1.9"/>
      <path d="M #{fmt(wx.call(3.0))} #{fmt(oy)} Q #{fmt(wx.call(2.25))} #{fmt(oy + 38)} #{fmt(wx.call(1.5))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="1.9"/>

      <!-- Key w-plane dots -->
      <circle cx="#{fmt(wx.call(1.0))}" cy="#{fmt(oy)}" r="4.3" fill="#7c3aed" stroke="#ffffff" stroke-width="1.4"/>
      <circle cx="#{fmt(wx.call(2.0))}" cy="#{fmt(oy)}" r="5" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(2.0))}" cy="#{fmt(wy.call(-1.0))}" r="4.8" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(Math.sqrt(3)))}" cy="#{fmt(oy)}" r="5.3" fill="#d97706" stroke="#ffffff" stroke-width="1.7"/>
      <circle cx="#{fmt(wx.call(3.0))}" cy="#{fmt(oy)}" r="4.8" fill="#d97706" stroke="#ffffff" stroke-width="1.5"/>

      <!-- Left Panel Callouts -->
      <rect x="52" y="120" width="150" height="24" rx="6" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="127" y="136" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#0369a1">|z| = 2 + Circle Tangent</text>

      <rect x="310" y="120" width="160" height="34" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="390" y="134" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#be123c">|z| = 1 (hits pole −1)</text>
      <text x="390" y="148" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#881337">Unrolls to Re(w) = 2</text>

      <!-- g(i) = 2 - i badge -->
      <line x1="#{fmt(wx.call(2.0) + 5)}" y1="#{fmt(wy.call(-1.0))}" x2="394" y2="356" stroke="#be123c" stroke-width="1.1"/>
      <rect x="388" y="344" width="84" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="430" y="358.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">g(i) = 2 − i</text>

      <rect x="52" y="374" width="184" height="34" rx="7" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="144" y="389" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#047857">|z|=3 [0, 1.5] + Tangent</text>
      <text x="144" y="402" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" fill="#065f46">|z|=5, 12 shrink onto w = 1</text>

      <rect x="294" y="374" width="178" height="34" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="383" y="389" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#b45309">Orbit: 0 → 3 → 1.5 → √3</text>
      <text x="383" y="402" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" fill="#78350f">Attractor z₊ = √3 ≈ 1.732</text>

      <rect x="42" y="444" width="438" height="30" rx="8" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="1"/>
      <text x="261" y="463" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0f172a">g(z) = 1 + 2/(z + 1) maps circles to circles/lines preserving tangent angles</text>

      <!-- RIGHT PANEL: APOLLONIUS CIRCLES FOR g(z) + EXPLICIT TANGENTS -->
      <rect x="514" y="72" width="442" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B. Apollonius Circles |(z + 3)/(z + 1)| = k &amp; Bezel-Barrier Tan</text>

      <!-- Real axis & k=1 vertical bisector Re(z) = -2 -->
      <line x1="532" y1="#{fmt(ay)}" x2="938" y2="#{fmt(ay)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(ax0)}" y1="114" x2="#{fmt(ax0)}" y2="386" stroke="#0f172a" stroke-width="2" stroke-dasharray="6 4"/>

      <!-- Apollonius circles k = 0.5 & 0.3 (around z1 = -3) and k = 2.0 & 3.0 (around z2 = -1) -->
      <circle cx="#{fmt(ap_cx1)}" cy="#{fmt(ay)}" r="#{fmt(ap_r)}" fill="rgba(5,150,105,0.08)" stroke="#059669" stroke-width="2.2"/>
      <circle cx="#{fmt(ax.call(-3.1978))}" cy="#{fmt(ay)}" r="#{fmt(0.6593 * asc)}" fill="rgba(5,150,105,0.12)" stroke="#059669" stroke-width="1.5" stroke-dasharray="4 3"/>
      <circle cx="#{fmt(ap_cx2)}" cy="#{fmt(ay)}" r="#{fmt(ap_r)}" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="2.2"/>
      <circle cx="#{fmt(ax.call(-0.75))}" cy="#{fmt(ay)}" r="#{fmt(0.75 * asc)}" fill="rgba(190,18,60,0.12)" stroke="#be123c" stroke-width="1.5" stroke-dasharray="4 3"/>

      <!-- Explicit Circle Tangent Lines at P1 (k=0.5) and P2 (k=2.0) + radial vectors -->
      <line x1="#{fmt(ap_cx1)}" y1="#{fmt(ay)}" x2="#{fmt(p1x)}" y2="#{fmt(p1y)}" stroke="#047857" stroke-width="1.3" stroke-dasharray="3 2"/>
      #{math_circle_tangent(ap_cx1, ay, ap_r, 125.0, 42.0, "#047857", 2.3)}
      <circle cx="#{fmt(p1x)}" cy="#{fmt(p1y)}" r="4.8" fill="#047857" stroke="#ffffff" stroke-width="1.5"/>

      <line x1="#{fmt(ap_cx2)}" y1="#{fmt(ay)}" x2="#{fmt(p2x)}" y2="#{fmt(p2y)}" stroke="#be123c" stroke-width="1.3" stroke-dasharray="3 2"/>
      #{math_circle_tangent(ap_cx2, ay, ap_r, 55.0, 42.0, "#be123c", 2.3)}
      <circle cx="#{fmt(p2x)}" cy="#{fmt(p2y)}" r="4.8" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>

      <!-- Zero z1 = -3 & Pole z2 = -1 -->
      <circle cx="#{fmt(ax.call(-3.0))}" cy="#{fmt(ay)}" r="5.5" fill="#059669" stroke="#ffffff" stroke-width="1.9"/>
      <circle cx="#{fmt(ax.call(-1.0))}" cy="#{fmt(ay)}" r="5.5" fill="#be123c" stroke="#ffffff" stroke-width="1.9"/>
      <rect x="#{fmt(ax.call(-3.0) - 36)}" y="#{fmt(ay + 12)}" width="72" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#6ee7b7" stroke-width="0.9"/>
      <text x="#{fmt(ax.call(-3.0))}" y="#{fmt(ay + 25)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#047857">Zero z₁=−3</text>
      <rect x="#{fmt(ax.call(-1.0) - 36)}" y="#{fmt(ay + 12)}" width="72" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#fda4af" stroke-width="0.9"/>
      <text x="#{fmt(ax.call(-1.0))}" y="#{fmt(ay + 25)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#be123c">Pole z₂=−1</text>

      <!-- Labels -->
      <rect x="530" y="116" width="136" height="32" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="598" y="130" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#047857">k = 0.5 Circle</text>
      <text x="598" y="143" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.5" fill="#065f46">+ Bezel-Barrier Tan</text>

      <rect x="802" y="116" width="138" height="32" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="871" y="130" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">k = 2.0 Circle</text>
      <text x="871" y="143" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.5" fill="#881337">+ Bezel-Barrier Tan</text>

      <rect x="681" y="388" width="108" height="22" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="735" y="403" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#0f172a">k = 1: Re = −2</text>

      <!-- Bottom Right Formula Bar -->
      <rect x="530" y="424" width="410" height="50" rx="9" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.1"/>
      <text x="735" y="443" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0f172a">C(k) = (−3 + k²) / (1 − k²),   ρ(k) = 2k / |1 − k²|</text>
      <text x="735" y="461" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#0369a1">Every tangent on an Apollonius circle meets the radial spoke at 90°</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_03_qx_mobius_circles_and_tangents_on_phi.svg"), svg)
end

# ==============================================================================
# FIGURE 1.4 — Classic 12:72 Clock R(x)=(x^2-9)/(x^2-x-6): 3 Tangents + Wheel
# ==============================================================================
def build_fig_04
  # Left Panel: Cartesian f(x) = 1 + 1/(x + 2) with THREE exact tangent lines!
  l_x0 = 66.0; l_x1 = 478.0; l_y0 = 114.0; l_y1 = 428.0
  sx = ->(x) { l_x0 + (x + 4.8) / 11.2 * (l_x1 - l_x0) }
  sy = ->(y) { l_y1 - (y + 2.4) / 6.2 * (l_y1 - l_y0) }

  hyp_l = (-4.8..-2.29).step(0.04).map do |x|
    y = 1.0 + 1.0 / (x + 2.0)
    (y >= -2.4 && y <= 3.8) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  hyp_r = (-1.64..6.3).step(0.04).map do |x|
    y = 1.0 + 1.0 / (x + 2.0)
    (y >= -2.4 && y <= 3.8) ? [sx.call(x), sy.call(y)] : nil
  end.compact

  # 3 Exact Tangent Lines:
  # T_{-1} at (-1, 2): y = 1 - x (slope -1)
  tm1 = [[-1.7, 2.7], [1.6, -0.6]].map { |x, y| [sx.call(x), sy.call(y)] }
  # T_0 at (0, 1.5): y = 1.5 - 0.25x (crimson flagship!)
  t0 = [[-1.5, 1.875], [6.2, -0.05]].map { |x, y| [sx.call(x), sy.call(y)] }
  # T_2 at (2, 1.25): y = 1.375 - 0.0625x (emerald!)
  t2 = [[-0.5, 1.406], [6.2, 0.988]].map { |x, y| [sx.call(x), sy.call(y)] }
  # Amber secant h = 1 through (0, 1.5) & (1, 1.333)
  sec = [[-1.2, 1.7], [5.4, 0.6]].map { |x, y| [sx.call(x), sy.call(y)] }

  # Right Panel: Classic 12:72 48-tick clock centered at (736, 276), R_out = 94, R_in = 64
  cx = 736.0; cy = 276.0; ro = 94.0; ri = 64.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  ticks48 = (0...48).map do |i|
    deg = i * 7.5
    hr = (i % 4 == 0)
    x1, y1 = pt.call(deg, hr ? ro - 6 : ro - 3)
    x2, y2 = pt.call(deg, hr ? ro + 4 : ro + 2)
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{hr ? '#0369a1' : '#cbd5e1'}' stroke-width='#{hr ? 1.5 : 0.9}'/>"
  end.join("\n      ")

  p0 = pt.call(0, ro); p30 = pt.call(30, ro); p36 = pt.call(36, ro)
  p45 = pt.call(45, ro); p60 = pt.call(60, ro); p90 = pt.call(90, ro); p180 = pt.call(180, ro)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 540" width="980" height="540" role="img" aria-label="Classic 12 to 72 reference fraction f(x) = 1 + 1/(x + 2) with three Cartesian tangent lines paired with its 48-tick Argand clock and Bezel-Barrier Tangents">
      <rect width="980" height="540" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.4 — Classic 12 : 72 Reference R(x) = (x² − 9)/(x² − x − 6): Tangents &amp; 48-Tick Wheel</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Compare directly against 12 : 60 (Figs. 1.1–1.2): here k = 6 gives 12 : 72, quarter-ticks (48), and flagship 1.5 / 9 spoke at 45° (f′(0) = −0.25).</text>

      <!-- LEFT PANEL: CARTESIAN MULTI-TANGENT GRAPH -->
      <rect x="24" y="72" width="474" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Curve f(x) = 1 + 1/(x + 2) with Three Exact Tangent Lines</text>

      <rect x="#{fmt(l_x0)}" y="#{fmt(l_y0)}" width="#{fmt(l_x1 - l_x0)}" height="#{fmt(l_y1 - l_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[-4, -2, 0, 2, 4, 6].map { |xv| "<line x1='#{fmt(sx.call(xv))}' y1='#{fmt(l_y0)}' x2='#{fmt(sx.call(xv))}' y2='#{fmt(l_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-2, -1, 0, 1, 2, 3].map { |yv| "<line x1='#{fmt(l_x0)}' y1='#{fmt(sy.call(yv))}' x2='#{fmt(l_x1)}' y2='#{fmt(sy.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(sx.call(0))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(0))}" y2="#{fmt(l_y1)}" stroke="#64748b" stroke-width="1.4"/>

      #{[-4, -2, 0, 2, 4, 6].map { |xv| "<text x='#{fmt(sx.call(xv))}' y='#{fmt(l_y1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.6' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[-2, 0, 1, 2, 3].map { |yv| "<text x='#{fmt(l_x0 - 6)}' y='#{fmt(sy.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.6' fill='#475569'>#{yv}</text>" }.join("\n      ")}

      <line x1="#{fmt(sx.call(-2))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(-2))}" y2="#{fmt(l_y1)}" stroke="#be123c" stroke-width="1.7" stroke-dasharray="6 4"/>
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(1))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(1))}" stroke="#059669" stroke-width="1.7" stroke-dasharray="6 4"/>

      <!-- Hyperbola -->
      <path d="#{polyline_path(hyp_l)}" fill="none" stroke="#0284c7" stroke-width="2.6"/>
      <path d="#{polyline_path(hyp_r)}" fill="none" stroke="#0284c7" stroke-width="2.6"/>

      <!-- Secant + 3 Tangents -->
      <path d="#{polyline_path(sec)}" fill="none" stroke="#d97706" stroke-width="1.6" stroke-dasharray="4 3"/>
      <path d="#{polyline_path(tm1)}" fill="none" stroke="#0369a1" stroke-width="2.1" stroke-dasharray="6 3"/>
      <path d="#{polyline_path(t0)}" fill="none" stroke="#be123c" stroke-width="2.5"/>
      <path d="#{polyline_path(t2)}" fill="none" stroke="#059669" stroke-width="1.9" stroke-dasharray="5 3"/>

      <!-- Points -->
      <circle cx="#{fmt(sx.call(-1))}" cy="#{fmt(sy.call(2.0))}" r="5" fill="#0369a1" stroke="#ffffff" stroke-width="1.7"/>
      <circle cx="#{fmt(sx.call(0))}" cy="#{fmt(sy.call(1.5))}" r="6" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(sx.call(2))}" cy="#{fmt(sy.call(1.25))}" r="4.8" fill="#059669" stroke="#ffffff" stroke-width="1.7"/>
      <circle cx="#{fmt(sx.call(3))}" cy="#{fmt(sy.call(1.2))}" r="5.4" fill="#ffffff" stroke="#0f172a" stroke-width="2.3"/>

      <!-- Clean Left Callouts -->
      <rect x="72" y="120" width="84" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="114" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#be123c">Pole x = −2</text>

      <rect x="242" y="120" width="228" height="50" rx="7" fill="#fff1f2" stroke="#be123c" stroke-width="1.2"/>
      <text x="356" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#0369a1">T₋₁ (−1,2): y = 1 − x (f′=−1.00)</text>
      <text x="356" y="149" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#be123c">T₀ (0,1.5): y = 1.5−.25x (f′=−.25)</text>
      <text x="356" y="163" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#047857">T₂ (2,1.25): f′(2) = −0.0625</text>

      <line x1="#{fmt(sx.call(3.0))}" y1="#{fmt(sy.call(1.2) - 7)}" x2="386" y2="216" stroke="#0f172a" stroke-width="1.2"/>
      <rect x="330" y="190" width="138" height="26" rx="6" fill="#f8fafc" stroke="#0f172a" stroke-width="1"/>
      <text x="399" y="207" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#0f172a">Hole (3, 1.2) · 0/0</text>

      <rect x="72" y="216" width="84" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="114" y="231" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#047857">Asym. y = 1</text>

      <rect x="272" y="384" width="198" height="34" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="371" y="399" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#92400e">T₀ hits y=1 at x=2, x-axis at 6</text>
      <text x="371" y="412" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" fill="#78350f">Fixed z₊ = (−1+√13)/2 ≈ 1.303</text>

      <rect x="42" y="468" width="438" height="36" rx="9" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.1"/>
      <text x="261" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#0369a1">f′(x) = −1 / (x + 2)²   ⇒   |f′(0)| = 0.25 (quarter-tick)</text>
      <text x="261" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.4" fill="#0c4a6e">Isometric radius R_iso = √|K| = √1 = 1 (x = −3 and x = −1)</text>

      <!-- RIGHT PANEL: 12:72 48-TICK ARGAND CIRCLE WITH BEZEL-BARRIER TANGENTS -->
      <rect x="514" y="72" width="442" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B. Classic 12 : 72 Clock (48 Ticks) &amp; Bezel-Barrier Tan</text>

      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ro)}" fill="#ffffff" stroke="#0284c7" stroke-width="2.4"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ri)}" fill="rgba(5,150,105,0.04)" stroke="#059669" stroke-width="1.7" stroke-dasharray="5 4"/>
      <line x1="#{fmt(cx - ro - 6)}" y1="#{fmt(cy)}" x2="#{fmt(cx + ro + 6)}" y2="#{fmt(cy)}" stroke="#e2e8f0" stroke-width="1.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy - ro - 6)}" x2="#{fmt(cx)}" y2="#{fmt(cy + ro + 6)}" stroke="#e2e8f0" stroke-width="1.2"/>
      #{ticks48}

      <!-- Bezel-barrier tangent lines at 45° (crimson 1.5/9) and 60° (isometric 2/12) and 90° (3/18) -->
      #{clock_rim_tangent(cx, cy, ro, 45.0, 32.0, "#be123c", 2.3)}
      #{clock_rim_tangent(cx, cy, ro, 60.0, 24.0, "#0369a1", 1.8)}
      #{clock_rim_tangent(cx, cy, ro, 90.0, 24.0, "#d97706", 1.8)}

      <!-- Spokes -->
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p0[0])}" y2="#{fmt(p0[1])}" stroke="#64748b" stroke-width="1.5"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p30[0])}" y2="#{fmt(p30[1])}" stroke="#059669" stroke-width="1.6"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p45[0])}" y2="#{fmt(p45[1])}" stroke="#be123c" stroke-width="3.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p60[0])}" y2="#{fmt(p60[1])}" stroke="#0284c7" stroke-width="2.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#d97706" stroke-width="2.0"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4.5" fill="#0f172a"/>

      <rect x="#{fmt(cx - 50)}" y="#{fmt(cy - 17)}" width="100" height="34" rx="7" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="1"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 2)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.4" font-weight="700" fill="#0369a1">Outer: f(x) [12]</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 11)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.2" font-weight="700" fill="#047857">Inner: 6·f(x) [72]</text>

      <!-- Dots -->
      <circle cx="#{fmt(p0[0])}" cy="#{fmt(p0[1])}" r="5" fill="#0f172a" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p30[0])}" cy="#{fmt(p30[1])}" r="4.8" fill="#059669" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p36[0])}" cy="#{fmt(p36[1])}" r="4.8" fill="#ffffff" stroke="#0f172a" stroke-width="2"/>
      <circle cx="#{fmt(p45[0])}" cy="#{fmt(p45[1])}" r="6.2" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(p60[0])}" cy="#{fmt(p60[1])}" r="5.2" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p90[0])}" cy="#{fmt(p90[1])}" r="5.2" fill="#d97706" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p180[0])}" cy="#{fmt(p180[1])}" r="4.5" fill="#64748b"/>

      <!-- Circumference Callouts -->
      <rect x="614" y="114" width="244" height="24" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="736" y="130" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#0f172a">0° (12/72) · x=−3 → f=0 · f′=−1</text>

      <line x1="#{fmt(p30[0] + 5)}" y1="#{fmt(p30[1] - 4)}" x2="816" y2="160" stroke="#059669" stroke-width="1.1"/>
      <text x="820" y="159" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#047857">30° (1/6): f=1, f′=0</text>
      <text x="820" y="172" font-family="SF Mono, monospace" font-size="8.7" fill="#475569">36° Hole: f=1.2 (7.2)</text>

      <line x1="#{fmt(p45[0] + 7)}" y1="#{fmt(p45[1] - 2)}" x2="824" y2="206" stroke="#be123c" stroke-width="1.5"/>
      <text x="828" y="201" font-family="Avenir Next, sans-serif" font-size="9.6" font-weight="800" fill="#be123c">45° (1.5/9) + Tan</text>
      <text x="828" y="214" font-family="SF Mono, monospace" font-size="8.9" font-weight="700" fill="#9f1239">x=0 · f′=−0.25</text>

      <line x1="#{fmt(p60[0] + 7)}" y1="#{fmt(p60[1] + 2)}" x2="836" y2="244" stroke="#0284c7" stroke-width="1.2"/>
      <text x="840" y="242" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#0369a1">60° (2/12): x=−1</text>
      <text x="840" y="254" font-family="SF Mono, monospace" font-size="8.7" fill="#0c4a6e">|f′|=1 (isometric)</text>

      <text x="844" y="284" font-family="SF Mono, monospace" font-size="9.1" font-weight="700" fill="#b45309">90° (3/18): x=−1.5</text>
      <text x="844" y="297" font-family="SF Mono, monospace" font-size="8.7" fill="#78350f">f′ = −4.0 (4×)</text>

      <text x="736" y="394" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#475569">180° · 6 / 36 (1 : 6 Denominator Lock)</text>
      <text x="628" y="280" text-anchor="end" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#475569">9 / 54</text>

      <!-- Bottom Right Comparison Strip -->
      <rect x="532" y="468" width="406" height="36" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="735" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#065f46">12 : 72 (k=6, 48 ticks at 7.5°)  vs.  12 : 60 (k=5, 72 ticks at 5°)</text>
      <text x="735" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.4" fill="#047857">Same universal construction protocol — each fraction tunes its own clock</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_04_rx_classic_12_72_tangents_and_clock.svg"), svg)
end

# ==============================================================================
# FIGURE 1.5 — Newsvendor Critical Fractile: 3 Tangents + Argand Circle Tangents
# ==============================================================================
def build_fig_05
  l_x0 = 66.0; l_x1 = 482.0; l_y0 = 114.0; l_y1 = 428.0
  sx = ->(x) { l_x0 + (x + 1.35) / 11.0 * (l_x1 - l_x0) }
  sy = ->(y) { l_y1 - (y + 0.15) / 1.40 * (l_y1 - l_y0) }

  curve_pos = (0.0..9.5).step(0.05).map { |x| [sx.call(x), sy.call(x / (x + 1.0))] }
  curve_neg = (-0.13..0.0).step(0.01).map { |x| [sx.call(x), sy.call(x / (x + 1.0))] }
  t0_pts = [[-0.13, -0.13], [1.18, 1.18]].map { |x, y| [sx.call(x), sy.call(y)] }
  t1_pts = [[-0.8, 0.05], [3.8, 1.20]].map { |x, y| [sx.call(x), sy.call(y)] }
  t3_pts = [[0.2, 0.575], [9.4, 1.15]].map { |x, y| [sx.call(x), sy.call(y)] }

  cx = 735.0; cy = 276.0; ro = 92.0; ri = 62.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  ticks_r = (0...24).map do |i|
    deg = i * 15.0; is_maj = (i % 2 == 0)
    x1, y1 = pt.call(deg, is_maj ? ro - 6 : ro - 3)
    x2, y2 = pt.call(deg, is_maj ? ro + 4 : ro + 2)
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{is_maj ? '#64748b' : '#cbd5e1'}' stroke-width='#{is_maj ? 1.4 : 0.9}'/>"
  end.join("\n      ")

  p0 = pt.call(0, ro); p45 = pt.call(45, ro); p90 = pt.call(90, ro)
  p180 = pt.call(180, ro); p270 = pt.call(270, ro); p315 = pt.call(315, ro); p342 = pt.call(342, ro)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 540" width="980" height="540" role="img" aria-label="Newsvendor critical fractile function phi(x) = x/(x+1) with exact tangent lines paired with its 12 to 72 directly proportional Argand circle and Bezel-Barrier Tangents">
      <rect width="980" height="540" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.5 — Newsvendor Critical Fractile φ(x) = x / (x + 1): Function Tangents &amp; Argand Circle</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Cost ratio x = c_u / c_o with exact tangents at x = 0, 1, 3. Right: Proportional 12 : 72 Argand wheel with Bezel-Barrier Tangents, z*, and φ′(x).</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="474" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Cartesian Fractile Curve φ(x) = 1 − 1/(x + 1) &amp; Tangent Lines</text>

      <rect x="#{fmt(l_x0)}" y="#{fmt(l_y0)}" width="#{fmt(l_x1 - l_x0)}" height="#{fmt(l_y1 - l_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[0, 1, 3, 5, 7, 9].map { |xv| "<line x1='#{fmt(sx.call(xv))}' y1='#{fmt(l_y0)}' x2='#{fmt(sx.call(xv))}' y2='#{fmt(l_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[0.0, 0.25, 0.5, 0.75, 1.0].map { |yv| "<line x1='#{fmt(l_x0)}' y1='#{fmt(sy.call(yv))}' x2='#{fmt(l_x1)}' y2='#{fmt(sy.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}

      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(sx.call(0))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(0))}" y2="#{fmt(l_y1)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(sx.call(-1))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(-1))}" y2="#{fmt(l_y1)}" stroke="#be123c" stroke-width="1.7" stroke-dasharray="5 4"/>
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(1.0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(1.0))}" stroke="#059669" stroke-width="1.7" stroke-dasharray="6 4"/>

      #{[-1, 0, 1, 3, 5, 7, 9].map { |xv| "<text x='#{fmt(sx.call(xv))}' y='#{fmt(l_y1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[[0.0, "0"], [0.25, ".25"], [0.5, ".50"], [0.75, ".75"], [1.0, "1.0"]].map { |yv, lb| "<text x='#{fmt(l_x0 - 6)}' y='#{fmt(sy.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{lb}</text>" }.join("\n      ")}
      <text x="#{fmt((l_x0 + l_x1) / 2)}" y="#{fmt(l_y1 + 29)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.5" font-weight="700" fill="#334155">Dimensionless Cost Ratio  x = c_u / c_o</text>

      <path d="#{polyline_path(t0_pts)}" fill="none" stroke="#059669" stroke-width="1.8" stroke-dasharray="5 3"/>
      <path d="#{polyline_path(t1_pts)}" fill="none" stroke="#be123c" stroke-width="2.5"/>
      <path d="#{polyline_path(t3_pts)}" fill="none" stroke="#d97706" stroke-width="2.1" stroke-dasharray="6 3"/>
      <path d="#{polyline_path(curve_neg)}" fill="none" stroke="#93c5fd" stroke-width="2.0" stroke-dasharray="3 2"/>
      <path d="#{polyline_path(curve_pos)}" fill="none" stroke="#0284c7" stroke-width="2.8"/>

      <polygon points="#{fmt(sx.call(1))},#{fmt(sy.call(0.5))} #{fmt(sx.call(3))},#{fmt(sy.call(0.5))} #{fmt(sx.call(3))},#{fmt(sy.call(1.0))}" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="1.2" stroke-dasharray="3 2"/>
      <rect x="172" y="290" width="106" height="17" rx="4" fill="#ffffff" fill-opacity="0.96" stroke="#fda4af" stroke-width="0.8"/>
      <text x="225" y="301.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" font-weight="700" fill="#be123c">Δx = +2, Δy = +0.5</text>

      <circle cx="#{fmt(sx.call(0))}" cy="#{fmt(sy.call(0))}" r="5" fill="#059669" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(sx.call(1))}" cy="#{fmt(sy.call(0.5))}" r="6.2" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(sx.call(3))}" cy="#{fmt(sy.call(0.75))}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(sx.call(9))}" cy="#{fmt(sy.call(0.9))}" r="5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.8"/>

      <rect x="168" y="120" width="108" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="222" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#047857">T₀: y = x (φ′=1)</text>
      <rect x="286" y="120" width="190" height="22" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="1"/>
      <text x="381" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#065f46">Asymptote y = 1 (100% Fill)</text>
      <rect x="86" y="394" width="76" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="124" y="409" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#be123c">Pole x = −1</text>

      <line x1="#{fmt(sx.call(1))}" y1="#{fmt(sy.call(0.5) + 7)}" x2="155" y2="338" stroke="#be123c" stroke-width="1.3"/>
      <rect x="130" y="338" width="246" height="38" rx="8" fill="#fff1f2" stroke="#be123c" stroke-width="1.3"/>
      <text x="253" y="354" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">x = 1 (c_u = c_o) ⇒ φ = 0.50, z* = 0</text>
      <text x="253" y="369" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#9f1239">Tangent: y = 0.25x + 0.25  (φ′ = +0.25)</text>

      <line x1="#{fmt(sx.call(3))}" y1="#{fmt(sy.call(0.75) + 6)}" x2="320" y2="274" stroke="#d97706" stroke-width="1.2"/>
      <rect x="284" y="274" width="192" height="36" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1.1"/>
      <text x="380" y="290" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#b45309">x = 3 ⇒ φ = 75%, z* = +0.674</text>
      <text x="380" y="304" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" fill="#78350f">Tangent slope φ′(3) = +0.0625</text>

      <rect x="342" y="216" width="134" height="32" rx="7" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="409" y="230" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#6d28d9">x = 9 → φ = 90%</text>
      <text x="409" y="243" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" fill="#5b21b6">z* = +1.28 · φ′ = .01</text>

      <rect x="42" y="468" width="438" height="36" rx="9" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.1"/>
      <text x="261" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#0369a1">Exact Möbius Twin: φ(x) = 2 − f(x − 1)  ⇒  φ′(1) = +0.25</text>
      <text x="261" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.4" fill="#0c4a6e">Scale-Invariant Ratio: (k·c_u) / (k·c_u + k·c_o) = c_u / (c_u + c_o) for all k &gt; 0</text>

      <!-- RIGHT PANEL: ARGAND CIRCLE WITH BEZEL-BARRIER TANGENTS -->
      <rect x="514" y="72" width="442" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B. Newsvendor Fractile, z* &amp; Bezel-Barrier Tan (12:72)</text>

      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ro)}" fill="#ffffff" stroke="#0284c7" stroke-width="2.4"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ri)}" fill="rgba(5,150,105,0.04)" stroke="#059669" stroke-width="1.7" stroke-dasharray="5 4"/>
      <line x1="#{fmt(cx - ro - 6)}" y1="#{fmt(cy)}" x2="#{fmt(cx + ro + 6)}" y2="#{fmt(cy)}" stroke="#e2e8f0" stroke-width="1.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy - ro - 6)}" x2="#{fmt(cx)}" y2="#{fmt(cy + ro + 6)}" stroke="#e2e8f0" stroke-width="1.2"/>
      #{ticks_r}

      <!-- Bezel-barrier tangent lines at 180° (6/36 crimson) and 270° (9/54 blue) -->
      #{clock_rim_tangent(cx, cy, ro, 180.0, 44.0, "#be123c", 2.2)}
      #{clock_rim_tangent(cx, cy, ro, 270.0, 26.0, "#0369a1", 1.8)}

      <line x1="#{fmt(p270[0])}" y1="#{fmt(p270[1])}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#93c5fd" stroke-width="1.6" stroke-dasharray="4 3"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p0[0])}" y2="#{fmt(p0[1])}" stroke="#0f172a" stroke-width="1.6"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p45[0])}" y2="#{fmt(p45[1])}" stroke="#059669" stroke-width="1.8"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#0284c7" stroke-width="2.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p180[0])}" y2="#{fmt(p180[1])}" stroke="#be123c" stroke-width="3.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p270[0])}" y2="#{fmt(p270[1])}" stroke="#0284c7" stroke-width="2.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p315[0])}" y2="#{fmt(p315[1])}" stroke="#7c3aed" stroke-width="1.8"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p342[0])}" y2="#{fmt(p342[1])}" stroke="#d97706" stroke-width="2.2"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4.5" fill="#0f172a"/>

      <rect x="#{fmt(cx - 50)}" y="#{fmt(cy - 17)}" width="100" height="34" rx="7" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="1"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 2)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">θ = 360°·φ(x)</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 11)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.2" font-weight="700" fill="#047857">12 : 72 Wheel</text>

      <circle cx="#{fmt(p0[0])}" cy="#{fmt(p0[1])}" r="5" fill="#0f172a" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p45[0])}" cy="#{fmt(p45[1])}" r="5" fill="#059669" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p90[0])}" cy="#{fmt(p90[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p180[0])}" cy="#{fmt(p180[1])}" r="6.5" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(p270[0])}" cy="#{fmt(p270[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p315[0])}" cy="#{fmt(p315[1])}" r="5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p342[0])}" cy="#{fmt(p342[1])}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.6"/>

      <rect x="635" y="114" width="200" height="24" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="735" y="130" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#0f172a">0° (0/0) · x=0 · φ=0% · φ′=1</text>

      <line x1="#{fmt(p45[0] + 6)}" y1="#{fmt(p45[1] - 4)}" x2="824" y2="196" stroke="#059669" stroke-width="1.1"/>
      <text x="828" y="191" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#047857">45° (1.5/9) · x=1/7</text>
      <text x="828" y="204" font-family="SF Mono, monospace" font-size="8.9" fill="#065f46">φ=12.5% · z*=−1.15</text>

      <text x="840" y="268" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">90° (3/18)</text>
      <text x="840" y="281" font-family="SF Mono, monospace" font-size="9" fill="#0c4a6e">x=1/3 · φ=25%</text>
      <text x="840" y="294" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">z*=−0.67 · φ′=.56</text>

      <rect x="562" y="390" width="346" height="40" rx="8" fill="#fff1f2" stroke="#be123c" stroke-width="1.4"/>
      <text x="735" y="407" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.4" font-weight="800" fill="#be123c">180° (6/36) · x = 1 (c_u = c_o) ⇒ φ = 50% · z* = 0</text>
      <text x="735" y="422" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#9f1239">Horizontal Bezel-Barrier Tangent + φ′(1) = +0.25</text>

      <text x="630" y="268" text-anchor="end" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">270° (9/54)</text>
      <text x="630" y="281" text-anchor="end" font-family="SF Mono, monospace" font-size="9" fill="#0c4a6e">x=3 · φ=75%</text>
      <text x="630" y="294" text-anchor="end" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">z*=+0.67 · φ′=.063</text>

      <line x1="#{fmt(p315[0] - 6)}" y1="#{fmt(p315[1] - 4)}" x2="646" y2="202" stroke="#7c3aed" stroke-width="1.1"/>
      <text x="642" y="198" text-anchor="end" font-family="Avenir Next, sans-serif" font-size="9.3" font-weight="700" fill="#6d28d9">315° · x=7 (87.5%)</text>
      <text x="642" y="211" text-anchor="end" font-family="SF Mono, monospace" font-size="8.8" fill="#5b21b6">z*=+1.15 · φ′=.016</text>

      <line x1="#{fmt(p342[0] - 5)}" y1="#{fmt(p342[1] - 4)}" x2="636" y2="160" stroke="#d97706" stroke-width="1.2"/>
      <rect x="524" y="142" width="114" height="32" rx="6" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="581" y="156" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" font-weight="700" fill="#b45309">342° · x=19 (95%)</text>
      <text x="581" y="169" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.6" fill="#78350f">z*=+1.645 · φ′=.0025</text>

      <rect x="532" y="468" width="406" height="36" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="735" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#065f46">Reciprocal Mirror: φ(1/x) = 1 − φ(x)  &amp;  z*(1/x) = −z*(x)</text>
      <text x="735" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#047857">Derivative Ratio Across Mirror Diameter: φ′(1/x) / φ′(x) = x²</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_05_newsvendor_tangents_and_argand_circle.svg"), svg)
end

# ==============================================================================
# FIGURE 1.6 — Universal ANY Rational Fraction f(z) = (az + b)/(cz + d) on Phi
# ==============================================================================
def build_fig_06
  z1x = 186.0; z2x = 306.0; ay = 248.0
  p_ang = -58.0 * Math::PI / 180.0
  px = 146.0 + 80.0 * Math.cos(p_ang)
  py = 248.0 + 80.0 * Math.sin(p_ang)

  icx = 564.0; icy = 232.0; ir_out = 52.0; ir_in = 30.0
  ocx = 852.0; ocy = 232.0; or_out = 52.0; or_in = 30.0
  th = 45.0 * Math::PI / 180.0
  zx = icx + ir_out * Math.cos(th); zy = icy - ir_out * Math.sin(th)
  wx = ocx + or_in * Math.cos(-th); wy = ocy - or_in * Math.sin(-th)
  dx2 = wx; dy2 = wy - 36.0

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" role="img" aria-label="Three mechanisms proving every degree-1 rational fraction creates directly proportional Argand circles on Phi">
      <defs>
        <marker id="arrDark" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto">
          <path d="M 0 1 L 10 5 L 0 9 z" fill="#0f172a"/>
        </marker>
        <marker id="arrCrimson" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto">
          <path d="M 0 1 L 10 5 L 0 9 z" fill="#be123c"/>
        </marker>
      </defs>
      <rect width="960" height="470" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.6 — Why Every Degree-1 Rational Fraction Generates Directly Proportional Argand Circles on Φ</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Mechanism A: Apollonius ratio |z − z₁|/|z − z₂| = k with Bezel-Barrier Tangent. Mechanisms B &amp; C: Pole inversion with −2θ spin and 1 : k conjugacy.</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="444" height="376" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Apollonius Ratio Circles: |f(z)| = |z − z₁| / |z − z₂| = k</text>

      <line x1="42" y1="#{fmt(ay)}" x2="450" y2="#{fmt(ay)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="246" y1="112" x2="246" y2="346" stroke="#0f172a" stroke-width="2" stroke-dasharray="6 4"/>

      <circle cx="146" cy="#{fmt(ay)}" r="80" fill="rgba(5,150,105,0.08)" stroke="#059669" stroke-width="2.2"/>
      <circle cx="174" cy="#{fmt(ay)}" r="40" fill="rgba(5,150,105,0.12)" stroke="#059669" stroke-width="1.6" stroke-dasharray="4 3"/>
      <circle cx="346" cy="#{fmt(ay)}" r="80" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="2.2"/>
      <circle cx="321" cy="#{fmt(ay)}" r="45" fill="rgba(190,18,60,0.12)" stroke="#be123c" stroke-width="1.6" stroke-dasharray="4 3"/>

      <!-- Witness triangle + explicit bezel-barrier tangent at P -->
      #{math_circle_tangent(146.0, ay, 80.0, 58.0, 34.0, "#0f172a", 1.9)}
      <line x1="#{fmt(px)}" y1="#{fmt(py)}" x2="#{fmt(z1x)}" y2="#{fmt(ay)}" stroke="#047857" stroke-width="1.8"/>
      <line x1="#{fmt(px)}" y1="#{fmt(py)}" x2="#{fmt(z2x)}" y2="#{fmt(ay)}" stroke="#d97706" stroke-width="1.8" stroke-dasharray="4 2"/>
      <circle cx="#{fmt(px)}" cy="#{fmt(py)}" r="5" fill="#0f172a" stroke="#ffffff" stroke-width="1.6"/>
      <rect x="52" y="144" width="124" height="20" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="114" y="157.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#0f172a">P (d₁/d₂ = 0.5) + tan</text>
      <line x1="176" y1="158" x2="#{fmt(px - 5)}" y2="#{fmt(py - 4)}" stroke="#0f172a" stroke-width="1"/>
      <rect x="190" y="206" width="20" height="14" rx="3" fill="#ffffff" fill-opacity="0.96"/>
      <text x="200" y="216" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#047857">d₁</text>
      <text x="260" y="206" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#b45309">d₂</text>

      <circle cx="#{fmt(z1x)}" cy="#{fmt(ay)}" r="5.8" fill="#059669" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(z2x)}" cy="#{fmt(ay)}" r="5.8" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <rect x="148" y="261" width="76" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#6ee7b7" stroke-width="0.9"/>
      <text x="186" y="274" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#047857">Zero z₁</text>
      <rect x="268" y="261" width="76" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#fda4af" stroke-width="0.9"/>
      <text x="306" y="274" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">Pole z₂</text>

      <rect x="44" y="112" width="122" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="105" y="127" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#047857">k = 0.5 (shrink)</text>
      <rect x="322" y="112" width="128" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="386" y="127" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#be123c">k = 2.0 (stretch)</text>
      <rect x="200" y="346" width="92" height="22" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="246" y="361" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#0f172a">k = 1 line</text>

      <rect x="42" y="384" width="408" height="48" rx="9" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.1"/>
      <text x="246" y="403" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#0f172a">Center C(k) = (z₁ − k²z₂) / (1 − k²)</text>
      <text x="246" y="421" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#0369a1">Radius ρ(k) = k·|z₁ − z₂| / |1 − k²|</text>

      <!-- RIGHT PANEL -->
      <rect x="492" y="72" width="444" height="376" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="510" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B &amp; C. Pole Circle → Asymptote Circle + Tangent −2θ Spin</text>

      <circle cx="#{fmt(icx)}" cy="#{fmt(icy)}" r="#{fmt(ir_out)}" fill="rgba(2,132,199,0.06)" stroke="#0284c7" stroke-width="2" stroke-dasharray="5 3"/>
      <circle cx="#{fmt(icx)}" cy="#{fmt(icy)}" r="#{fmt(ir_in)}" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="2"/>
      <line x1="#{fmt(icx)}" y1="#{fmt(icy)}" x2="#{fmt(zx)}" y2="#{fmt(zy)}" stroke="#0284c7" stroke-width="2"/>
      <circle cx="#{fmt(icx)}" cy="#{fmt(icy)}" r="4.2" fill="#be123c"/>
      <circle cx="#{fmt(zx)}" cy="#{fmt(zy)}" r="4.8" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <rect x="#{fmt(icx - 24)}" y="#{fmt(icy + 7)}" width="48" height="15" rx="4" fill="#ffffff" fill-opacity="0.95"/>
      <text x="#{fmt(icx)}" y="#{fmt(icy + 17.5)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">z_pole</text>
      <text x="#{fmt(zx + 6)}" y="#{fmt(zy - 6)}" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0369a1">z (+θ)</text>
      <text x="#{fmt(icx + 24)}" y="310" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.8" font-weight="700" fill="#0369a1">Input: |z − z_pole| = R</text>
      <text x="#{fmt(icx + 24)}" y="326" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" fill="#475569">Outer R = 2, Inner R = 1</text>

      <line x1="652" y1="#{fmt(icy)}" x2="764" y2="#{fmt(icy)}" stroke="#0f172a" stroke-width="2.2" marker-end="url(#arrDark)"/>
      <rect x="642" y="#{fmt(icy - 26)}" width="132" height="20" rx="5" fill="#f8fafc" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="708" y="#{fmt(icy - 12.5)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0f172a">f(z) = A + K/(z−z_p)</text>

      <circle cx="#{fmt(ocx)}" cy="#{fmt(icy)}" r="#{fmt(or_out)}" fill="rgba(190,18,60,0.07)" stroke="#be123c" stroke-width="2"/>
      <circle cx="#{fmt(ocx)}" cy="#{fmt(icy)}" r="#{fmt(or_in)}" fill="rgba(2,132,199,0.09)" stroke="#0284c7" stroke-width="2" stroke-dasharray="5 3"/>
      <line x1="#{fmt(ocx)}" y1="#{fmt(ocy)}" x2="#{fmt(wx)}" y2="#{fmt(wy)}" stroke="#0284c7" stroke-width="2"/>
      <line x1="#{fmt(wx)}" y1="#{fmt(wy)}" x2="#{fmt(dx2)}" y2="#{fmt(dy2)}" stroke="#be123c" stroke-width="2.4" marker-end="url(#arrCrimson)"/>
      <circle cx="#{fmt(ocx)}" cy="#{fmt(ocy)}" r="4.2" fill="#059669"/>
      <circle cx="#{fmt(wx)}" cy="#{fmt(wy)}" r="4.8" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>

      <line x1="#{fmt(ocx - 4)}" y1="#{fmt(ocy - 3)}" x2="808" y2="152" stroke="#059669" stroke-width="1"/>
      <rect x="774" y="132" width="60" height="20" rx="5" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="0.9"/>
      <text x="804" y="145.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#047857">A = a/c</text>

      <line x1="#{fmt(dx2)}" y1="#{fmt(dy2 - 4)}" x2="884" y2="154" stroke="#be123c" stroke-width="1"/>
      <rect x="844" y="132" width="80" height="20" rx="5" fill="#fff1f2" stroke="#fda4af" stroke-width="0.9"/>
      <text x="884" y="145.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">f′(z) (−2θ)</text>

      <line x1="#{fmt(wx + 5)}" y1="#{fmt(wy + 4)}" x2="896" y2="274" stroke="#0284c7" stroke-width="1"/>
      <rect x="876" y="274" width="52" height="19" rx="5" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="0.9"/>
      <text x="902" y="287" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0369a1">w (−θ)</text>

      <text x="#{fmt(ocx - 20)}" y="310" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.8" font-weight="700" fill="#047857">Image: |w − A| = |K| / R</text>
      <text x="#{fmt(ocx - 20)}" y="326" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" fill="#475569">Constant |f′(z)| = |K| / R²</text>

      <rect x="510" y="356" width="408" height="76" rx="10" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.2"/>
      <text x="714" y="376" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="11" font-weight="700" fill="#0369a1">Mechanism C — Universal 1 : k Direct-Proportion Conjugacy</text>
      <text x="714" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.5" font-weight="700" fill="#0c4a6e">ζ = k·z   ⇒   f̃_k(ζ) = k · f(ζ / k)</text>
      <text x="714" y="418" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" fill="#047857">Every circle scales by k while slope f̃_k′(k·z) = f′(z) stays invariant.</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_06_universal_any_rational_fraction_circles.svg"), svg)
end

# ==============================================================================
# FIGURE 1.7 — Concentric Mobius Circles & 400-Circle 6-Fold Fractal Inside 12:72
# ==============================================================================
def build_fig_07
  sc = 152.0; ox = 266.0; oy = 264.0
  wx = ->(re) { ox + (re - 1.0) * sc }
  wy = ->(im) { oy - im * sc }

  cx = 744.0; cy = 268.0; big_r = 124.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  fractal_circles = []
  build_level = lambda do |x, y, rad, depth|
    return if depth == 0
    sub_r = rad / 3.0
    centers = [[x, y]]
    6.times do |k|
      ang = k * 60.0 * Math::PI / 180.0
      centers << [x + (2.0 * sub_r) * Math.sin(ang), y - (2.0 * sub_r) * Math.cos(ang)]
    end
    centers.each do |nx, ny|
      stroke_col, fill_col, sw =
        case depth
        when 3 then ["#0284c7", "rgba(2,132,199,0.06)", 1.4]
        when 2 then ["#059669", "rgba(5,150,105,0.08)", 0.9]
        else        ["#7c3aed", "rgba(124,58,237,0.12)", 0.45]
        end
      fractal_circles << "<circle cx='#{fmt(nx)}' cy='#{fmt(ny)}' r='#{fmt(sub_r)}' fill='#{fill_col}' stroke='#{stroke_col}' stroke-width='#{sw}'/>"
      build_level.call(nx, ny, sub_r, depth - 1)
    end
  end
  build_level.call(cx, cy, big_r, 3)

  clock_labels = (1..12).map do |h|
    deg = (h % 12) * 30.0
    lx, ly = pt.call(deg, big_r + 19.0)
    tx1, ty1 = pt.call(deg, big_r - 4)
    tx2, ty2 = pt.call(deg, big_r + 4)
    hi = (h == 12 || h == 6)
    col = hi ? "#be123c" : (h.even? ? "#0369a1" : "#64748b")
    fw = hi ? "800" : (h.even? ? "700" : "600")
    "<line x1='#{fmt(tx1)}' y1='#{fmt(ty1)}' x2='#{fmt(tx2)}' y2='#{fmt(ty2)}' stroke='#{col}' stroke-width='#{hi ? 2.2 : 1.3}'/>" \
    "<text x='#{fmt(lx)}' y='#{fmt(ly + 3.5)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='#{hi ? 10.2 : 9}' font-weight='#{fw}' fill='#{col}'>#{h}/#{h * 6}</text>"
  end.join("\n      ")

  v45x, v45y = pt.call(45.0, big_r)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 510" width="980" height="510" role="img" aria-label="Exact Mobius concentric circle images on Phi alongside the 400-circle 6-fold fractal seated inside the 12 to 72 Argand clock">
      <rect width="980" height="510" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 1.7 — Classic Concentric Möbius Circles &amp; 400-Circle 6-Fold Fractal on Φ</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Exact w-plane images of |z| = 1, 2 (Re(w) = 1.25), 3, 6, 12 with orbit to z₊. Right: 400-circle 6-fold fractal (D ≈ 1.7712).</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="474" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#0369a1">A. Classic f(z) = 1 + 1/(z + 2) Concentric Circle Images</text>

      <rect x="44" y="112" width="434" height="304" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      <line x1="44" y1="#{fmt(oy)}" x2="478" y2="#{fmt(oy)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(wx.call(0.0))}" y1="112" x2="#{fmt(wx.call(0.0))}" y2="416" stroke="#94a3b8" stroke-width="1.2" stroke-dasharray="3 3"/>
      #{[0.0, 0.5, 1.0, 1.5, 2.0].map { |rv| "<text x='#{fmt(wx.call(rv))}' y='429' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.5' fill='#475569'>#{rv}</text>" }.join("\n      ")}

      <circle cx="#{fmt(wx.call(0.6))}" cy="#{fmt(oy)}" r="#{fmt(0.6 * sc)}" fill="rgba(5,150,105,0.06)" stroke="#059669" stroke-width="2.2"/>
      <circle cx="#{fmt(wx.call(5.0 / 3.0))}" cy="#{fmt(oy)}" r="#{fmt((1.0 / 3.0) * sc)}" fill="rgba(2,132,199,0.08)" stroke="#0284c7" stroke-width="2.2"/>
      <circle cx="#{fmt(wx.call(0.9375))}" cy="#{fmt(oy)}" r="#{fmt(0.1875 * sc)}" fill="rgba(13,148,136,0.09)" stroke="#0d9488" stroke-width="1.8"/>
      <circle cx="#{fmt(wx.call(0.9857))}" cy="#{fmt(oy)}" r="#{fmt(0.0857 * sc)}" fill="rgba(124,58,237,0.12)" stroke="#7c3aed" stroke-width="1.8"/>
      <line x1="#{fmt(wx.call(1.25))}" y1="112" x2="#{fmt(wx.call(1.25))}" y2="416" stroke="#be123c" stroke-width="2.5" stroke-dasharray="6 4"/>

      <path d="M #{fmt(wx.call(0.0))} #{fmt(oy)} Q #{fmt(wx.call(0.75))} #{fmt(oy - 54)} #{fmt(wx.call(1.5))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="2.0"/>
      <path d="M #{fmt(wx.call(1.5))} #{fmt(oy)} Q #{fmt(wx.call(1.39))} #{fmt(oy + 28)} #{fmt(wx.call(1.2857))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="2.0"/>

      <circle cx="#{fmt(wx.call(1.0))}" cy="#{fmt(oy)}" r="4.5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.25))}" cy="#{fmt(oy)}" r="4.8" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.25))}" cy="#{fmt(wy.call(-0.25))}" r="4.5" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.3028))}" cy="#{fmt(oy)}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(wx.call(1.5))}" cy="#{fmt(oy)}" r="4.5" fill="#d97706" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.2))}" cy="#{fmt(oy)}" r="4.5" fill="#ffffff" stroke="#0f172a" stroke-width="2"/>

      <rect x="52" y="120" width="136" height="24" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="120" y="136" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#047857">|z| = 3 → [0, 1.2]</text>
      <rect x="314" y="120" width="156" height="34" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="392" y="134" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#be123c">|z| = 2 (hits pole −2)</text>
      <text x="392" y="148" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" fill="#881337">Unrolls to Re(w) = 1.25</text>
      <rect x="344" y="176" width="126" height="24" rx="6" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="407" y="192" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#0369a1">|z| = 1 → [4/3, 2]</text>

      <line x1="#{fmt(wx.call(1.25) + 5)}" y1="#{fmt(wy.call(-0.25) + 4)}" x2="334" y2="332" stroke="#be123c" stroke-width="1.2"/>
      <rect x="328" y="328" width="138" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="397" y="342.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">f(2i) = 1.25 − 0.25i</text>

      <rect x="52" y="366" width="176" height="40" rx="7" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="140" y="382" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#6d28d9">|z| = 6 &amp; 12 contract</text>
      <text x="140" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#5b21b6">tightly around w = 1</text>

      <rect x="292" y="366" width="178" height="40" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="381" y="382" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.6" font-weight="700" fill="#b45309">Orbit: 0 → 1.5 → 1.286 → z₊</text>
      <text x="381" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#78350f">Attractor z₊ ≈ 1.3028</text>

      <rect x="42" y="442" width="438" height="32" rx="8" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="1"/>
      <text x="261" y="462" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0f172a">Compare with Fig. 1.3: pole −1 unrolls |z|=1; pole −2 unrolls |z|=2</text>

      <!-- RIGHT PANEL -->
      <rect x="514" y="72" width="442" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="12.8" font-weight="700" fill="#047857">B. 400-Circle 6-Fold Fractal Seated Inside the 12 : 72 Clock</text>

      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(big_r)}" fill="#fafcff" stroke="#0f172a" stroke-width="2.2"/>
      #{fractal_circles.join("\n      ")}

      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(v45x)}" y2="#{fmt(v45y)}" stroke="#be123c" stroke-width="2.6"/>
      <circle cx="#{fmt(v45x)}" cy="#{fmt(v45y)}" r="4.5" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <text x="#{fmt(v45x + 10)}" y="#{fmt(v45y - 6)}" font-family="SF Mono, monospace" font-size="9.3" font-weight="800" fill="#be123c">1.5/9</text>

      #{clock_labels}

      <rect x="524" y="432" width="422" height="44" rx="8" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1.1"/>
      <text x="735" y="449" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" font-weight="700" fill="#5b21b6">Route 2: 6-Fold 7-Disk Fractal (400 circles) · D = ln 7 / ln 3 ≈ 1.7712</text>
      <text x="735" y="466" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.7" fill="#4c1d95">Route 1: Perturbed Julia R_ε(z) &amp; Q_ε(z) = (z² − 2z − 15 + ε)/(z² − 4z − 5)</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_07_mobius_circles_and_fractal_bridge.svg"), svg)
end

# Regenerate canonical 7 Chapter 1 SVG figures in place (preserving Ch02 & Study Guide SVGs)
build_fig_01
build_fig_02
build_fig_03
build_fig_04
build_fig_05
build_fig_06
build_fig_07

puts "Generated 7 exact Chapter 1 vector SVG figures in #{FIG_DIR}."
