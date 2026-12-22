#!/usr/bin/env ruby
# frozen_string_literal: true
# Reproducible Vector Figure Generator for SVH GitHub Textbook — Chapter 1
# Produces 5 mathematically exact, visually QA-verified, GitHub light/dark-mode safe SVG figures.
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

# ==============================================================================
# FIGURE 1.1 — Auxiliary Quadratic Checks + Cartesian f(x) & Exact Tangent Line
# ==============================================================================
def build_fig_01
  # Left panel: x in [-4.5, 8.5], y in [-22, 16]
  l_x0 = 68.0; l_x1 = 446.0; l_y0 = 114.0; l_y1 = 428.0
  sx = ->(x) { l_x0 + (x + 4.5) / 13.0 * (l_x1 - l_x0) }
  sy = ->(y) { l_y1 - (y + 22.0) / 38.0 * (l_y1 - l_y0) }

  p_y1 = (-4.2..8.2).step(0.1).map do |x|
    y = x * x - 5.0 * x - 14.0
    (y >= -22.0 && y <= 16.0) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  p_y2 = (-4.2..5.5).step(0.1).map do |x|
    y = x * x - x - 6.0
    (y >= -22.0 && y <= 16.0) ? [sx.call(x), sy.call(y)] : nil
  end.compact
  p_gcd = [[-4.5, -10.0], [2.0, 16.0]].map { |x, y| [sx.call(x), sy.call(y)] }

  # Right panel: f(x) = 1 + 1/(x + 2), x in [-5.0, 6.5], y in [-2.8, 3.8]
  r_x0 = 540.0; r_x1 = 938.0; r_y0 = 114.0; r_y1 = 428.0
  tx = ->(x) { r_x0 + (x + 5.0) / 11.5 * (r_x1 - r_x0) }
  ty = ->(y) { r_y1 - (y + 2.8) / 6.6 * (r_y1 - r_y0) }

  hyp_left = (-5.0..-2.26).step(0.04).map do |x|
    y = 1.0 + 1.0 / (x + 2.0)
    (y >= -2.8 && y <= 3.8) ? [tx.call(x), ty.call(y)] : nil
  end.compact
  hyp_right = (-1.65..6.4).step(0.04).map do |x|
    y = 1.0 + 1.0 / (x + 2.0)
    (y >= -2.8 && y <= 3.8) ? [tx.call(x), ty.call(y)] : nil
  end.compact

  # Secant h = 1 through (0, 1.5) and (1, 1.3333): y = 1.5 - (1/6)x
  sec_pts = [[-1.6, 1.5 + 1.6 / 6.0], [5.8, 1.5 - 5.8 / 6.0]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Exact tangent at x = 0: y = 1.5 - 0.25x
  tan_pts = [[-1.6, 1.9], [6.2, -0.05]].map { |x, y| [tx.call(x), ty.call(y)] }
  # Fixed-point line y = x
  diag_pts = [[-2.8, -2.8], [3.8, 3.8]].map { |x, y| [tx.call(x), ty.call(y)] }

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 520" width="980" height="520" role="img" aria-label="Auxiliary quadratic checks locking the pole x equals -2 alongside the Cartesian graph of f(x) = 1 + 1/(x + 2) with exact tangent line at (0, 1.5)">
      <rect width="980" height="520" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16.5" font-weight="700" fill="#0f172a">Figure 1.1 — Fractions First: Auxiliary Quadratic Pole Lock and Cartesian Tangent Line</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.5" fill="#475569">Left: Both quadratics and their Euclidean GCD 4(x + 2) lock the pole x = −2. Right: Hyperbola f(x) = 1 + 1/(x + 2) with tangent f′(0) = −0.25.</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="444" height="426" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#0369a1">A. Auxiliary Quadratic Checks &amp; Euclidean GCD Pole Lock</text>

      <!-- Left grid & axes -->
      <rect x="#{fmt(l_x0)}" y="#{fmt(l_y0)}" width="#{fmt(l_x1 - l_x0)}" height="#{fmt(l_y1 - l_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[-4, -2, 0, 2, 4, 6, 8].map { |xv| "<line x1='#{fmt(sx.call(xv))}' y1='#{fmt(l_y0)}' x2='#{fmt(sx.call(xv))}' y2='#{fmt(l_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-20, -10, 0, 10].map { |yv| "<line x1='#{fmt(l_x0)}' y1='#{fmt(sy.call(yv))}' x2='#{fmt(l_x1)}' y2='#{fmt(sy.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(0))}" stroke="#64748b" stroke-width="1.5"/>
      <line x1="#{fmt(sx.call(0))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(0))}" y2="#{fmt(l_y1)}" stroke="#64748b" stroke-width="1.5"/>

      <!-- Axis tick numbers -->
      #{[-4, -2, 3, 7].map { |xv| "<text x='#{fmt(sx.call(xv))}' y='#{fmt(l_y1 + 14)}' text-anchor='middle' font-family='SF Mono, Menlo, monospace' font-size='10' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[-20, -10, 0, 10].map { |yv| "<text x='#{fmt(l_x0 - 6)}' y='#{fmt(sy.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, Menlo, monospace' font-size='10' fill='#475569'>#{yv}</text>" }.join("\n      ")}

      <!-- Curves -->
      <path d="#{polyline_path(p_y1)}" fill="none" stroke="#0284c7" stroke-width="2.4"/>
      <path d="#{polyline_path(p_y2)}" fill="none" stroke="#059669" stroke-width="2.4"/>
      <path d="#{polyline_path(p_gcd)}" fill="none" stroke="#be123c" stroke-width="2.2" stroke-dasharray="6 4"/>

      <!-- Key root markers -->
      <circle cx="#{fmt(sx.call(-2))}" cy="#{fmt(sy.call(0))}" r="6.5" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(sx.call(3))}" cy="#{fmt(sy.call(0))}" r="5.5" fill="#ffffff" stroke="#059669" stroke-width="2.4"/>
      <circle cx="#{fmt(sx.call(7))}" cy="#{fmt(sy.call(0))}" r="5" fill="#0284c7" stroke="#ffffff" stroke-width="1.8"/>

      <!-- Left Callouts placed strictly in open whitespace -->
      <rect x="114" y="120" width="144" height="24" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="186" y="136" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#be123c">GCD: y₂ − y₁ = 4(x+2)</text>

      <rect x="292" y="120" width="146" height="24" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="365" y="136" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#047857">y₂ = (x − 3)(x + 2)</text>

      <!-- Bottom-left empty quadrant for y1 label -->
      <rect x="74" y="394" width="146" height="24" rx="6" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="147" y="410" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#0369a1">y₁ = (x − 7)(x + 2)</text>

      <!-- Leader to shared pole (-2, 0) in clean lower-left whitespace -->
      <line x1="#{fmt(sx.call(-2))}" y1="#{fmt(sy.call(0) + 8)}" x2="128" y2="338" stroke="#be123c" stroke-width="1.2"/>
      <rect x="74" y="338" width="118" height="34" rx="7" fill="#fff1f2" stroke="#be123c" stroke-width="1.1"/>
      <text x="133" y="353" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">Shared Pole x = −2</text>
      <text x="133" y="366" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.3" fill="#881337">All 3 curves cross here</text>

      <!-- Leader to canceled root (3, 0) -->
      <line x1="#{fmt(sx.call(3))}" y1="#{fmt(sy.call(0) - 7)}" x2="314" y2="208" stroke="#059669" stroke-width="1.2"/>
      <rect x="266" y="182" width="122" height="24" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="1"/>
      <text x="327" y="198" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" font-weight="700" fill="#047857">Hole Root x = 3</text>

      <!-- Bottom Left Formula Bar -->
      <rect x="42" y="452" width="408" height="34" rx="9" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="1"/>
      <text x="246" y="473" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#0f172a">R(x) = (x−3)(x+3) / [(x−3)(x+2)]  →  f(x) = 1 + 1/(x + 2)</text>

      <!-- RIGHT PANEL -->
      <rect x="492" y="72" width="464" height="426" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="510" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#047857">B. Cartesian Curve f(x) = 1 + 1/(x + 2), Secant &amp; Tangent Line</text>

      <!-- Right grid & axes -->
      <rect x="#{fmt(r_x0)}" y="#{fmt(r_y0)}" width="#{fmt(r_x1 - r_x0)}" height="#{fmt(r_y1 - r_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[-4, -2, 0, 2, 4, 6].map { |xv| "<line x1='#{fmt(tx.call(xv))}' y1='#{fmt(r_y0)}' x2='#{fmt(tx.call(xv))}' y2='#{fmt(r_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-2, -1, 0, 1, 2, 3].map { |yv| "<line x1='#{fmt(r_x0)}' y1='#{fmt(ty.call(yv))}' x2='#{fmt(r_x1)}' y2='#{fmt(ty.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(r_x0)}" y1="#{fmt(ty.call(0))}" x2="#{fmt(r_x1)}" y2="#{fmt(ty.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(tx.call(0))}" y1="#{fmt(r_y0)}" x2="#{fmt(tx.call(0))}" y2="#{fmt(r_y1)}" stroke="#64748b" stroke-width="1.4"/>

      <!-- Axis tick numbers -->
      #{[-4, -2, 0, 2, 4, 6].map { |xv| "<text x='#{fmt(tx.call(xv))}' y='#{fmt(r_y1 + 14)}' text-anchor='middle' font-family='SF Mono, Menlo, monospace' font-size='10' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[-2, 0, 1, 2, 3].map { |yv| "<text x='#{fmt(r_x0 - 6)}' y='#{fmt(ty.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, Menlo, monospace' font-size='10' fill='#475569'>#{yv}</text>" }.join("\n      ")}

      <!-- Asymptotes and fixed-point diagonal -->
      <line x1="#{fmt(tx.call(-2))}" y1="#{fmt(r_y0)}" x2="#{fmt(tx.call(-2))}" y2="#{fmt(r_y1)}" stroke="#be123c" stroke-width="1.8" stroke-dasharray="6 4"/>
      <line x1="#{fmt(r_x0)}" y1="#{fmt(ty.call(1))}" x2="#{fmt(r_x1)}" y2="#{fmt(ty.call(1))}" stroke="#059669" stroke-width="1.8" stroke-dasharray="6 4"/>
      <path d="#{polyline_path(diag_pts)}" fill="none" stroke="#94a3b8" stroke-width="1.3" stroke-dasharray="4 4"/>

      <!-- Hyperbola branches -->
      <path d="#{polyline_path(hyp_left)}" fill="none" stroke="#0284c7" stroke-width="2.6"/>
      <path d="#{polyline_path(hyp_right)}" fill="none" stroke="#0284c7" stroke-width="2.6"/>

      <!-- Amber secant (h = 1) & Crimson Tangent Line T_0(x) = 1.5 - 0.25x -->
      <path d="#{polyline_path(sec_pts)}" fill="none" stroke="#d97706" stroke-width="2.0" stroke-dasharray="5 3"/>
      <path d="#{polyline_path(tan_pts)}" fill="none" stroke="#be123c" stroke-width="2.6"/>

      <!-- Slope triangle strictly UNDERNEATH tangent line: (2, 1.0) -> (2, 0.5) -> (4, 0.5) -->
      <polygon points="#{fmt(tx.call(2))},#{fmt(ty.call(1.0))} #{fmt(tx.call(2))},#{fmt(ty.call(0.5))} #{fmt(tx.call(4))},#{fmt(ty.call(0.5))}" fill="rgba(190,18,60,0.10)" stroke="#be123c" stroke-width="1.3" stroke-dasharray="3 2"/>
      <rect x="#{fmt(tx.call(2) - 56)}" y="#{fmt(ty.call(0.75) - 8)}" width="52" height="16" rx="4" fill="#ffffff" fill-opacity="0.95"/>
      <text x="#{fmt(tx.call(2) - 6)}" y="#{fmt(ty.call(0.75) + 3.5)}" text-anchor="end" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">Δy = −0.5</text>
      <rect x="#{fmt(tx.call(3.0) - 24)}" y="#{fmt(ty.call(0.5) + 4)}" width="48" height="15" rx="4" fill="#ffffff" fill-opacity="0.95"/>
      <text x="#{fmt(tx.call(3.0))}" y="#{fmt(ty.call(0.5) + 14.5)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">Δx = +2</text>

      <!-- Special Points -->
      <circle cx="#{fmt(tx.call(-2.3028))}" cy="#{fmt(ty.call(-2.3028))}" r="4.5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(tx.call(1.3028))}" cy="#{fmt(ty.call(1.3028))}" r="4.5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(tx.call(1.0))}" cy="#{fmt(ty.call(4.0 / 3.0))}" r="4.5" fill="#d97706" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(tx.call(3.0))}" cy="#{fmt(ty.call(1.2))}" r="5.5" fill="#ffffff" stroke="#0f172a" stroke-width="2.4"/>
      <circle cx="#{fmt(tx.call(0.0))}" cy="#{fmt(ty.call(1.5))}" r="6" fill="#be123c" stroke="#ffffff" stroke-width="2"/>

      <!-- Clean Right Callouts -->
      <rect x="546" y="120" width="84" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="588" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#be123c">Pole x = −2</text>

      <rect x="706" y="120" width="224" height="36" rx="7" fill="#fff1f2" stroke="#be123c" stroke-width="1.2"/>
      <text x="818" y="135" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">Tangent at (0, 1.5): y = 1.5 − 0.25x</text>
      <text x="818" y="149" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" fill="#9f1239">Amber secant (h = 1): slope −0.167</text>
      <line x1="#{fmt(tx.call(0.0))}" y1="#{fmt(ty.call(1.5) - 7)}" x2="736" y2="156" stroke="#be123c" stroke-width="1.2"/>

      <!-- Hole callout -->
      <line x1="#{fmt(tx.call(3.0))}" y1="#{fmt(ty.call(1.2) - 7)}" x2="830" y2="200" stroke="#0f172a" stroke-width="1.2"/>
      <rect x="780" y="176" width="146" height="24" rx="6" fill="#f8fafc" stroke="#0f172a" stroke-width="1"/>
      <text x="853" y="192" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#0f172a">Hole (3, 1.2) · 0/0</text>

      <!-- Asymptote tag -->
      <rect x="546" y="216" width="86" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="589" y="231" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#047857">Asym. y = 1</text>

      <!-- Fixed points tags -->
      <rect x="546" y="394" width="132" height="24" rx="6" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="612" y="410" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#6d28d9">z₋ ≈ −2.30 (repel)</text>

      <rect x="730" y="388" width="198" height="32" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="829" y="402" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#92400e">Fixed z₊ ≈ 1.30 (y = x)</text>
      <text x="829" y="415" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#78350f">Tangent hits x-axis at x = 6</text>

      <!-- Bottom Right Formula Bar -->
      <rect x="510" y="452" width="428" height="34" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="724" y="473" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#065f46">f′(x) = lim(h→0) [f(x+h)−f(x)]/h = −1/(x + 2)²  ⇒  f′(0) = −0.25</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_01_fractions_quadratics_and_cartesian_tangent.svg"), svg)
end

# ==============================================================================
# FIGURE 1.2 — 48-Tick 12:72 Argand Circle Laying Out x, f(x), and f'(x)
# ==============================================================================
def build_fig_02
  cx = 248.0; cy = 294.0; r_out = 152.0; r_in = 102.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  # Build all 48 quarter-hour ticks (7.5 deg each)
  ticks_svg = (0...48).map do |i|
    deg = i * 7.5
    is_hour = (i % 4 == 0)
    is_oct = (i % 6 == 0)
    r1 = is_hour ? r_out - 9 : (is_oct ? r_out - 7 : r_out - 4.5)
    r2 = is_hour ? r_out + 5 : r_out + 2.5
    x1, y1 = pt.call(deg, r1)
    x2, y2 = pt.call(deg, r2)
    col = is_hour ? "#0369a1" : "#94a3b8"
    w = is_hour ? 1.8 : 1.0
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{col}' stroke-width='#{w}'/>"
  end.join("\n      ")

  # Inner spiral loop echoing Page 2 inward contraction
  spiral_pts = (0..120).map do |k|
    deg = 45.0 + k * 5.2
    rad = 80.0 * Math.exp(-k * 0.014)
    pt.call(deg, rad)
  end

  # Clean hour labels inside the annulus with opaque white pill backdrops drawn AFTER spokes!
  # Offset 90° (3/18) slightly to 98° and 60° (2/12) to 67° so they sit cleanly beside spokes too.
  inner_hour_tags = [
    [0, "12/72", 127.0], [67, "2/12", 127.0], [98, "3/18", 127.0], [120, "4/24", 127.0],
    [150, "5/30", 127.0], [180, "6/36", 127.0], [210, "7/42", 127.0], [240, "8/48", 127.0],
    [270, "9/54", 127.0], [300, "10/60", 127.0], [330, "11/66", 127.0]
  ].map do |deg, lbl, rad|
    tx_p, ty_p = pt.call(deg, rad)
    w = lbl.length >= 5 ? 36 : 30
    "<rect x='#{fmt(tx_p - w / 2.0)}' y='#{fmt(ty_p - 7.5)}' width='#{w}' height='15' rx='4' fill='#ffffff' fill-opacity='0.96' stroke='#e2e8f0' stroke-width='0.7'/>" \
    "<text x='#{fmt(tx_p)}' y='#{fmt(ty_p + 3.2)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='8.8' font-weight='700' fill='#334155'>#{lbl}</text>"
  end.join("\n      ")

  # Spokes with exact (x, f(x), f'(x))
  p0_o = pt.call(0, r_out)
  p30_o = pt.call(30, r_out); p30_i = pt.call(30, r_in)
  p36_o = pt.call(36, r_out)
  p45_o = pt.call(45, r_out); p45_i = pt.call(45, r_in)
  p60_o = pt.call(60, r_out); p60_i = pt.call(60, r_in)
  p90_o = pt.call(90, r_out); p90_i = pt.call(90, r_in)
  p180_o = pt.call(180, r_out)
  p270_o = pt.call(270, r_out)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 540" width="980" height="540" role="img" aria-label="48-tick 12 to 72 directly proportional Argand circle laying out x, f(x), and f'(x) together">
      <rect width="980" height="540" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16.5" font-weight="700" fill="#0f172a">Figure 1.2 — The 12 : 72 Directly Proportional Argand Circle: Laying Out x, f(x), and f′(x)</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.5" fill="#475569">48 quarter-hour ticks (7.5° each) lock outer f(x) to inner 6·f(x) while mapping each spoke to input x, output f(x), and slope f′(x) = −1/(x + 2)².</text>

      <!-- Main Wheel Canvas -->
      <rect x="24" y="72" width="676" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>

      <!-- Outer / Inner rings -->
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_out + 10)}" fill="none" stroke="rgba(5,150,105,0.12)" stroke-width="14"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_out)}" fill="#ffffff" stroke="#0284c7" stroke-width="2.4"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(r_in)}" fill="rgba(2,132,199,0.035)" stroke="#059669" stroke-width="1.8" stroke-dasharray="5 4"/>
      <line x1="#{fmt(cx - r_out - 6)}" y1="#{fmt(cy)}" x2="#{fmt(cx + r_out + 6)}" y2="#{fmt(cy)}" stroke="#e2e8f0" stroke-width="1.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy - r_out - 6)}" x2="#{fmt(cx)}" y2="#{fmt(cy + r_out + 6)}" stroke="#e2e8f0" stroke-width="1.2"/>

      <!-- 48 quarter-hour ticks -->
      #{ticks_svg}

      <!-- Page 2 inward-returning blue loop hint -->
      <path d="#{polyline_path(spiral_pts)}" fill="none" stroke="rgba(2,132,199,0.28)" stroke-width="1.6" stroke-dasharray="4 3"/>

      <!-- Spokes (drawn BEFORE opaque hour badges so spokes never slice through digits) -->
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p0_o[0])}" y2="#{fmt(p0_o[1])}" stroke="#64748b" stroke-width="1.5"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p30_o[0])}" y2="#{fmt(p30_o[1])}" stroke="#059669" stroke-width="1.7"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p36_o[0])}" y2="#{fmt(p36_o[1])}" stroke="#475569" stroke-width="1.3" stroke-dasharray="3 3"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p45_o[0])}" y2="#{fmt(p45_o[1])}" stroke="#be123c" stroke-width="3.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p60_o[0])}" y2="#{fmt(p60_o[1])}" stroke="#0284c7" stroke-width="2.1"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p90_o[0])}" y2="#{fmt(p90_o[1])}" stroke="#d97706" stroke-width="2.2"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4.8" fill="#0f172a"/>

      <!-- Inner ring hour/inner ratios in crisp opaque white badges -->
      #{inner_hour_tags}

      <!-- Center wheel legend -->
      <rect x="#{fmt(cx - 56)}" y="#{fmt(cy - 18)}" width="112" height="36" rx="8" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="1"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 3)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" font-weight="700" fill="#0369a1">Outer: f(x) [12]</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 11)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" font-weight="700" fill="#047857">Inner: 6·f(x) [72]</text>

      <!-- Spoke dots -->
      <circle cx="#{fmt(p0_o[0])}" cy="#{fmt(p0_o[1])}" r="5.5" fill="#0f172a" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p30_o[0])}" cy="#{fmt(p30_o[1])}" r="5.5" fill="#059669" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p30_i[0])}" cy="#{fmt(p30_i[1])}" r="3.5" fill="#059669"/>
      <circle cx="#{fmt(p36_o[0])}" cy="#{fmt(p36_o[1])}" r="5.5" fill="#ffffff" stroke="#0f172a" stroke-width="2.2"/>
      <circle cx="#{fmt(p45_o[0])}" cy="#{fmt(p45_o[1])}" r="6.8" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(p45_i[0])}" cy="#{fmt(p45_i[1])}" r="4.5" fill="#be123c"/>
      <circle cx="#{fmt(p60_o[0])}" cy="#{fmt(p60_o[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p60_i[0])}" cy="#{fmt(p60_i[1])}" r="3.5" fill="#0284c7"/>
      <circle cx="#{fmt(p90_o[0])}" cy="#{fmt(p90_o[1])}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(p90_i[0])}" cy="#{fmt(p90_i[1])}" r="3.5" fill="#d97706"/>
      <circle cx="#{fmt(p180_o[0])}" cy="#{fmt(p180_o[1])}" r="4.5" fill="#64748b"/>
      <circle cx="#{fmt(p270_o[0])}" cy="#{fmt(p270_o[1])}" r="4.5" fill="#64748b"/>

      <!-- Widened Top 0° callout pill (296px wide for generous margins) -->
      <rect x="100" y="86" width="296" height="28" rx="7" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="248" y="104" text-anchor="middle" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#0f172a">0° (12/72) · x = −3 → f = 0 (0) · f′ = −1</text>

      <!-- Bottom 180° & Left 270° callouts -->
      <text x="#{fmt(cx)}" y="478" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.5" font-weight="700" fill="#475569">180° · 6 / 36 (Exact 1 : 6 Denominator Lock)</text>
      <text x="76" y="#{fmt(cy + 4)}" text-anchor="end" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#475569">9 / 54</text>

      <!-- Right-Side Spoke Callout Stack inside Canvas (x: 442..686) -->
      <polyline points="#{fmt(p30_o[0] + 6)},#{fmt(p30_o[1] - 4)} 416,120 442,120" fill="none" stroke="#059669" stroke-width="1.3"/>
      <rect x="442" y="102" width="244" height="36" rx="8" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="454" y="118" font-family="Avenir Next, sans-serif" font-size="10.6" font-weight="700" fill="#047857">30° (1/6) · x → ∞  ⇒  f = 1 (6)</text>
      <text x="454" y="132" font-family="SF Mono, monospace" font-size="9.6" fill="#065f46">f′(∞) = 0  (horizontal asymptote)</text>

      <polyline points="#{fmt(p36_o[0] + 6)},#{fmt(p36_o[1] - 2)} 422,168 442,168" fill="none" stroke="#475569" stroke-width="1.2" stroke-dasharray="3 2"/>
      <rect x="442" y="150" width="244" height="36" rx="8" fill="#f8fafc" stroke="#94a3b8" stroke-width="1.1"/>
      <text x="454" y="166" font-family="Avenir Next, sans-serif" font-size="10.6" font-weight="700" fill="#0f172a">36° Hole · x = 3  ⇒  f = 1.2 (7.2)</text>
      <text x="454" y="180" font-family="SF Mono, monospace" font-size="9.6" fill="#475569">f′(3) = −0.04  (beside 1.25 tick)</text>

      <polyline points="#{fmt(p45_o[0] + 7)},#{fmt(p45_o[1] + 2)} 426,222 442,222" fill="none" stroke="#be123c" stroke-width="2.0"/>
      <rect x="442" y="198" width="244" height="48" rx="9" fill="#fff1f2" stroke="#be123c" stroke-width="1.6"/>
      <text x="454" y="216" font-family="Avenir Next, sans-serif" font-size="11" font-weight="800" fill="#be123c">45° (1.5 / 9) · x = 0 ⇒ f(0) = 1.5 (9)</text>
      <text x="454" y="232" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#9f1239">f′(0) = −0.25 (exact quarter-tick)</text>

      <polyline points="#{fmt(p60_o[0] + 7)},#{fmt(p60_o[1] + 4)} 424,276 442,276" fill="none" stroke="#0284c7" stroke-width="1.4"/>
      <rect x="442" y="258" width="244" height="36" rx="8" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.1"/>
      <text x="454" y="274" font-family="Avenir Next, sans-serif" font-size="10.6" font-weight="700" fill="#0369a1">60° (2/12) · x = −1  ⇒  f = 2 (12)</text>
      <text x="454" y="288" font-family="SF Mono, monospace" font-size="9.6" fill="#0c4a6e">f′(−1) = −1.00  (isometric ring)</text>

      <polyline points="#{fmt(p90_o[0] + 7)},#{fmt(p90_o[1])} 424,330 442,330" fill="none" stroke="#d97706" stroke-width="1.5"/>
      <rect x="442" y="306" width="244" height="48" rx="8" fill="#fffbeb" stroke="#fcd34d" stroke-width="1.2"/>
      <text x="454" y="324" font-family="Avenir Next, sans-serif" font-size="10.6" font-weight="700" fill="#b45309">90° (3/18) · x = −1.5 ⇒ f = 3 (18)</text>
      <text x="454" y="340" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#78350f">f′(−1.5) = −4.00  (4× pole stretch)</text>

      <!-- Quarter-tick angular key box -->
      <rect x="442" y="370" width="244" height="122" rx="10" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.1"/>
      <text x="456" y="392" font-family="Avenir Next, sans-serif" font-size="11.5" font-weight="700" fill="#0f172a">Exact 6 : 1 Angular Partition</text>
      <text x="456" y="412" font-family="SF Mono, monospace" font-size="10" fill="#334155">5.0°   = 1 inner unit (360° / 72)</text>
      <text x="456" y="430" font-family="SF Mono, monospace" font-size="10" fill="#334155">7.5°   = 1 quarter-tick (Δh = 0.25)</text>
      <text x="456" y="448" font-family="SF Mono, monospace" font-size="10" fill="#334155">30.0°  = 1 outer hour (6 inner)</text>
      <text x="456" y="466" font-family="SF Mono, monospace" font-size="10" font-weight="700" fill="#be123c">45.0°  = 1.5 / 9 octant (red vector)</text>
      <text x="456" y="483" font-family="SF Mono, monospace" font-size="9.6" fill="#047857">Rule:  n_inner = 6 · h_outer</text>

      <!-- FAR RIGHT COLUMN: 3-Zone Derivative Key Cards -->
      <rect x="716" y="72" width="240" height="114" rx="12" fill="#ecfdf5" stroke="#059669" stroke-width="1.3"/>
      <text x="732" y="96" font-family="Avenir Next, sans-serif" font-size="12.5" font-weight="700" fill="#047857">Zone 1: Compression</text>
      <text x="732" y="116" font-family="SF Mono, monospace" font-size="11.2" font-weight="700" fill="#065f46">|x + 2| &gt; 1  ⇒  |f′(x)| &lt; 1</text>
      <text x="732" y="138" font-family="Avenir Next, sans-serif" font-size="11" fill="#065f46">Tiny circles shrink toward w = 1.</text>
      <text x="732" y="155" font-family="Avenir Next, sans-serif" font-size="11" fill="#065f46">Holds x = 0 (|f′| = 0.25), hole x = 3</text>
      <text x="732" y="172" font-family="Avenir Next, sans-serif" font-size="11" fill="#065f46">(|f′| = 0.04), and attractor z₊.</text>

      <rect x="716" y="200" width="240" height="106" rx="12" fill="#f0f9ff" stroke="#0284c7" stroke-width="1.3"/>
      <text x="732" y="224" font-family="Avenir Next, sans-serif" font-size="12.5" font-weight="700" fill="#0369a1">Zone 2: Isometric Ring</text>
      <text x="732" y="244" font-family="SF Mono, monospace" font-size="11.2" font-weight="700" fill="#0c4a6e">|x + 2| = 1  ⇒  |f′(x)| = 1</text>
      <text x="732" y="266" font-family="Avenir Next, sans-serif" font-size="11" fill="#0c4a6e">Exact 1-to-1 scale preservation on</text>
      <text x="732" y="283" font-family="Avenir Next, sans-serif" font-size="11" fill="#0c4a6e">rim: x = −3 (0°) and x = −1 (60°).</text>

      <rect x="716" y="320" width="240" height="114" rx="12" fill="#fff1f2" stroke="#be123c" stroke-width="1.3"/>
      <text x="732" y="344" font-family="Avenir Next, sans-serif" font-size="12.5" font-weight="700" fill="#be123c">Zone 3: Pole Blow-Up</text>
      <text x="732" y="364" font-family="SF Mono, monospace" font-size="11.2" font-weight="700" fill="#881337">|x + 2| &lt; 1  ⇒  |f′(x)| &gt; 1</text>
      <text x="732" y="386" font-family="Avenir Next, sans-serif" font-size="11" fill="#881337">Inside the unit disk around pole −2:</text>
      <text x="732" y="403" font-family="Avenir Next, sans-serif" font-size="11" fill="#881337">x = −1.5 stretches 4×; z₋ repels</text>
      <text x="732" y="420" font-family="Avenir Next, sans-serif" font-size="11" fill="#881337">10.9×; pole x = −2 shoots to ∞.</text>

      <rect x="716" y="448" width="240" height="70" rx="12" fill="#fffbeb" stroke="#d97706" stroke-width="1.2"/>
      <text x="836" y="472" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="11.5" font-weight="700" fill="#b45309">Direct Proportionality Invariant</text>
      <text x="836" y="492" text-anchor="middle" font-family="SF Mono, monospace" font-size="11" font-weight="700" fill="#78350f">Outer / Inner = 1 / 6  (or 1 / k)</text>
      <text x="836" y="508" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" fill="#92400e">Every spoke holds all three: (x, f, f′)</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_02_dual_scale_argand_circle_x_fx_fprime.svg"), svg)
end

# ==============================================================================
# FIGURE 1.3 — Newsvendor Critical Fractile: Cartesian Tangents + Argand Circle
# ==============================================================================
def build_fig_03
  # Left Panel: phi(x) = x / (x + 1), x in [-1.35, 9.65], y in [-0.15, 1.25]
  l_x0 = 66.0; l_x1 = 482.0; l_y0 = 114.0; l_y1 = 428.0
  sx = ->(x) { l_x0 + (x + 1.35) / 11.0 * (l_x1 - l_x0) }
  sy = ->(y) { l_y1 - (y + 0.15) / 1.40 * (l_y1 - l_y0) }

  curve_pos = (0.0..9.5).step(0.05).map { |x| [sx.call(x), sy.call(x / (x + 1.0))] }
  curve_neg = (-0.13..0.0).step(0.01).map { |x| [sx.call(x), sy.call(x / (x + 1.0))] }

  t0_pts = [[-0.13, -0.13], [1.18, 1.18]].map { |x, y| [sx.call(x), sy.call(y)] }
  t1_pts = [[-0.8, 0.05], [3.8, 1.20]].map { |x, y| [sx.call(x), sy.call(y)] }
  t3_pts = [[0.2, 0.575], [9.4, 1.15]].map { |x, y| [sx.call(x), sy.call(y)] }

  # Right Panel: Argand Circle centered at (735, 276), slightly tighter ro=92 for roomy labels!
  cx = 735.0; cy = 276.0; ro = 92.0; ri = 62.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }

  ticks_r = (0...24).map do |i|
    deg = i * 15.0
    is_maj = (i % 2 == 0)
    x1, y1 = pt.call(deg, is_maj ? ro - 6 : ro - 3)
    x2, y2 = pt.call(deg, is_maj ? ro + 4 : ro + 2)
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{is_maj ? '#64748b' : '#cbd5e1'}' stroke-width='#{is_maj ? 1.4 : 0.9}'/>"
  end.join("\n      ")

  p0 = pt.call(0, ro)
  p45 = pt.call(45, ro)
  p90 = pt.call(90, ro)
  p180 = pt.call(180, ro)
  p270 = pt.call(270, ro)
  p315 = pt.call(315, ro)
  p342 = pt.call(342, ro)

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 540" width="980" height="540" role="img" aria-label="Newsvendor critical fractile function phi(x) = x/(x+1) with exact tangent lines paired with its 12 to 72 directly proportional Argand circle">
      <rect width="980" height="540" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16.5" font-weight="700" fill="#0f172a">Figure 1.3 — Newsvendor Critical Fractile φ(x) = x / (x + 1): Function Tangent Lines &amp; Argand Circle</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Cost ratio x = c_u / c_o with exact tangents at x = 0, 1, 3. Right: Proportional 12 : 72 Argand wheel (θ = 360°·φ(x)) carrying z* and φ′(x).</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="474" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#0369a1">A. Cartesian Fractile Curve φ(x) = 1 − 1/(x + 1) &amp; Tangent Lines</text>

      <rect x="#{fmt(l_x0)}" y="#{fmt(l_y0)}" width="#{fmt(l_x1 - l_x0)}" height="#{fmt(l_y1 - l_y0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[0, 1, 3, 5, 7, 9].map { |xv| "<line x1='#{fmt(sx.call(xv))}' y1='#{fmt(l_y0)}' x2='#{fmt(sx.call(xv))}' y2='#{fmt(l_y1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[0.0, 0.25, 0.5, 0.75, 1.0].map { |yv| "<line x1='#{fmt(l_x0)}' y1='#{fmt(sy.call(yv))}' x2='#{fmt(l_x1)}' y2='#{fmt(sy.call(yv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}

      <!-- Axes -->
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(0))}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(sx.call(0))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(0))}" y2="#{fmt(l_y1)}" stroke="#64748b" stroke-width="1.4"/>

      <!-- Pole x = -1 and Asymptote y = 1 -->
      <line x1="#{fmt(sx.call(-1))}" y1="#{fmt(l_y0)}" x2="#{fmt(sx.call(-1))}" y2="#{fmt(l_y1)}" stroke="#be123c" stroke-width="1.7" stroke-dasharray="5 4"/>
      <line x1="#{fmt(l_x0)}" y1="#{fmt(sy.call(1.0))}" x2="#{fmt(l_x1)}" y2="#{fmt(sy.call(1.0))}" stroke="#059669" stroke-width="1.7" stroke-dasharray="6 4"/>

      <!-- Axis labels -->
      #{[-1, 0, 1, 3, 5, 7, 9].map { |xv| "<text x='#{fmt(sx.call(xv))}' y='#{fmt(l_y1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{xv}</text>" }.join("\n      ")}
      #{[[0.0, "0"], [0.25, ".25"], [0.5, ".50"], [0.75, ".75"], [1.0, "1.0"]].map { |yv, lb| "<text x='#{fmt(l_x0 - 6)}' y='#{fmt(sy.call(yv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.8' fill='#475569'>#{lb}</text>" }.join("\n      ")}
      <text x="#{fmt((l_x0 + l_x1) / 2)}" y="#{fmt(l_y1 + 29)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.5" font-weight="700" fill="#334155">Dimensionless Cost Ratio  x = c_u / c_o</text>

      <!-- Tangent lines -->
      <path d="#{polyline_path(t0_pts)}" fill="none" stroke="#059669" stroke-width="1.8" stroke-dasharray="5 3"/>
      <path d="#{polyline_path(t1_pts)}" fill="none" stroke="#be123c" stroke-width="2.5"/>
      <path d="#{polyline_path(t3_pts)}" fill="none" stroke="#d97706" stroke-width="2.1" stroke-dasharray="6 3"/>

      <!-- Hyperbola -->
      <path d="#{polyline_path(curve_neg)}" fill="none" stroke="#93c5fd" stroke-width="2.0" stroke-dasharray="3 2"/>
      <path d="#{polyline_path(curve_pos)}" fill="none" stroke="#0284c7" stroke-width="2.8"/>

      <!-- Slope triangle on Crimson Tangent at x = 1: (1, 0.5) -> (3, 0.5) -> (3, 1.0) -->
      <polygon points="#{fmt(sx.call(1))},#{fmt(sy.call(0.5))} #{fmt(sx.call(3))},#{fmt(sy.call(0.5))} #{fmt(sx.call(3))},#{fmt(sy.call(1.0))}" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="1.2" stroke-dasharray="3 2"/>
      <rect x="172" y="290" width="106" height="17" rx="4" fill="#ffffff" fill-opacity="0.96" stroke="#fda4af" stroke-width="0.8"/>
      <text x="225" y="301.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" font-weight="700" fill="#be123c">Δx = +2, Δy = +0.5</text>

      <!-- Key points on curve -->
      <circle cx="#{fmt(sx.call(0))}" cy="#{fmt(sy.call(0))}" r="5" fill="#059669" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(sx.call(1))}" cy="#{fmt(sy.call(0.5))}" r="6.2" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(sx.call(3))}" cy="#{fmt(sy.call(0.75))}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(sx.call(9))}" cy="#{fmt(sy.call(0.9))}" r="5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.8"/>

      <!-- Clean Left Callouts (strictly clear of all lines) -->
      <!-- T0 pill placed cleanly to the right of the green T0 line -->
      <rect x="168" y="120" width="108" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="222" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#047857">T₀: y = x (φ′=1)</text>

      <rect x="286" y="120" width="190" height="22" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="1"/>
      <text x="381" y="135" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#065f46">Asymptote y = 1 (100% Fill)</text>

      <!-- Horizontal Pole badge strictly right of x = -1 dashed line -->
      <rect x="86" y="394" width="76" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="124" y="409" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#be123c">Pole x = −1</text>

      <!-- Crimson tangent callout placed neatly below curve with vertical-down leader -->
      <line x1="#{fmt(sx.call(1))}" y1="#{fmt(sy.call(0.5) + 7)}" x2="155" y2="338" stroke="#be123c" stroke-width="1.3"/>
      <rect x="130" y="338" width="246" height="38" rx="8" fill="#fff1f2" stroke="#be123c" stroke-width="1.3"/>
      <text x="253" y="354" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">x = 1 (c_u = c_o) ⇒ φ = 0.50, z* = 0</text>
      <text x="253" y="369" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#9f1239">Tangent: y = 0.25x + 0.25  (φ′ = +0.25)</text>

      <!-- Amber tangent x = 3 callout -->
      <line x1="#{fmt(sx.call(3))}" y1="#{fmt(sy.call(0.75) + 6)}" x2="320" y2="274" stroke="#d97706" stroke-width="1.2"/>
      <rect x="284" y="274" width="192" height="36" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1.1"/>
      <text x="380" y="290" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.8" font-weight="700" fill="#b45309">x = 3 ⇒ φ = 75%, z* = +0.674</text>
      <text x="380" y="304" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" fill="#78350f">Tangent slope φ′(3) = +0.0625</text>

      <!-- Point x = 9 callout -->
      <rect x="342" y="216" width="134" height="32" rx="7" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="409" y="230" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#6d28d9">x = 9 → φ = 90%</text>
      <text x="409" y="243" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" fill="#5b21b6">z* = +1.28 · φ′ = .01</text>

      <!-- Bottom Left Twin Formula Bar -->
      <rect x="42" y="468" width="438" height="36" rx="9" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.1"/>
      <text x="261" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#0369a1">Exact Möbius Twin: φ(x) = 2 − f(x − 1)  ⇒  φ′(1) = +0.25 = |f′(0)|</text>
      <text x="261" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#0c4a6e">Scale-Invariant Ratio: (k·c_u) / (k·c_u + k·c_o) = c_u / (c_u + c_o) for all k &gt; 0</text>

      <!-- RIGHT PANEL: ARGAND CIRCLE -->
      <rect x="514" y="72" width="442" height="446" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#047857">B. Newsvendor Fractile &amp; z* on the 12 : 72 Argand Circle</text>

      <!-- Circle rings -->
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ro)}" fill="#ffffff" stroke="#0284c7" stroke-width="2.4"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ri)}" fill="rgba(5,150,105,0.04)" stroke="#059669" stroke-width="1.7" stroke-dasharray="5 4"/>
      <line x1="#{fmt(cx - ro - 6)}" y1="#{fmt(cy)}" x2="#{fmt(cx + ro + 6)}" y2="#{fmt(cy)}" stroke="#e2e8f0" stroke-width="1.2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy - ro - 6)}" x2="#{fmt(cx)}" y2="#{fmt(cy + ro + 6)}" stroke="#e2e8f0" stroke-width="1.2"/>
      #{ticks_r}

      <!-- Mirror symmetry chord connecting x = 1/3 (90°) and x = 3 (270°) -->
      <line x1="#{fmt(p270[0])}" y1="#{fmt(p270[1])}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#93c5fd" stroke-width="1.6" stroke-dasharray="4 3"/>

      <!-- Spokes -->
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p0[0])}" y2="#{fmt(p0[1])}" stroke="#0f172a" stroke-width="1.6"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p45[0])}" y2="#{fmt(p45[1])}" stroke="#059669" stroke-width="1.8"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p90[0])}" y2="#{fmt(p90[1])}" stroke="#0284c7" stroke-width="2.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p180[0])}" y2="#{fmt(p180[1])}" stroke="#be123c" stroke-width="3.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p270[0])}" y2="#{fmt(p270[1])}" stroke="#0284c7" stroke-width="2.0"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p315[0])}" y2="#{fmt(p315[1])}" stroke="#7c3aed" stroke-width="1.8"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(p342[0])}" y2="#{fmt(p342[1])}" stroke="#d97706" stroke-width="2.2"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4.5" fill="#0f172a"/>

      <!-- Center badge -->
      <rect x="#{fmt(cx - 50)}" y="#{fmt(cy - 17)}" width="100" height="34" rx="7" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="1"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 2)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">θ = 360°·φ(x)</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 11)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.2" font-weight="700" fill="#047857">12 : 72 Wheel</text>

      <!-- Spoke dots -->
      <circle cx="#{fmt(p0[0])}" cy="#{fmt(p0[1])}" r="5" fill="#0f172a" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p45[0])}" cy="#{fmt(p45[1])}" r="5" fill="#059669" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p90[0])}" cy="#{fmt(p90[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p180[0])}" cy="#{fmt(p180[1])}" r="6.5" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(p270[0])}" cy="#{fmt(p270[1])}" r="5.5" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p315[0])}" cy="#{fmt(p315[1])}" r="5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.6"/>
      <circle cx="#{fmt(p342[0])}" cy="#{fmt(p342[1])}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.6"/>

      <!-- Generously spaced Circumference Labels -->
      <!-- 0 deg top -->
      <rect x="635" y="114" width="200" height="24" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="735" y="130" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.4" font-weight="700" fill="#0f172a">0° (0/0) · x=0 · φ=0% · φ′=1</text>

      <!-- 45 deg upper-right (cleanly outside dot at 800, 211) -->
      <line x1="#{fmt(p45[0] + 6)}" y1="#{fmt(p45[1] - 4)}" x2="824" y2="196" stroke="#059669" stroke-width="1.1"/>
      <text x="828" y="191" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#047857">45° (1.5/9) · x=1/7</text>
      <text x="828" y="204" font-family="SF Mono, monospace" font-size="8.9" fill="#065f46">φ=12.5% · z*=−1.15</text>

      <!-- 90 deg east -->
      <text x="840" y="268" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">90° (3/18)</text>
      <text x="840" y="281" font-family="SF Mono, monospace" font-size="9" fill="#0c4a6e">x=1/3 · φ=25%</text>
      <text x="840" y="294" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">z*=−0.67 · φ′=.56</text>

      <!-- 180 deg south crimson -->
      <rect x="562" y="388" width="346" height="40" rx="8" fill="#fff1f2" stroke="#be123c" stroke-width="1.4"/>
      <text x="735" y="405" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.4" font-weight="800" fill="#be123c">180° (6/36) · x = 1 (c_u = c_o) ⇒ φ = 50% · z* = 0</text>
      <text x="735" y="420" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#9f1239">Quarter-Tick Twin Derivative: φ′(1) = +0.25</text>

      <!-- 270 deg west -->
      <text x="630" y="268" text-anchor="end" font-family="Avenir Next, sans-serif" font-size="9.5" font-weight="700" fill="#0369a1">270° (9/54)</text>
      <text x="630" y="281" text-anchor="end" font-family="SF Mono, monospace" font-size="9" fill="#0c4a6e">x=3 · φ=75%</text>
      <text x="630" y="294" text-anchor="end" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">z*=+0.67 · φ′=.063</text>

      <!-- 315 deg upper-left (cleanly outside dot at 670, 211) -->
      <line x1="#{fmt(p315[0] - 6)}" y1="#{fmt(p315[1] - 4)}" x2="646" y2="202" stroke="#7c3aed" stroke-width="1.1"/>
      <text x="642" y="198" text-anchor="end" font-family="Avenir Next, sans-serif" font-size="9.3" font-weight="700" fill="#6d28d9">315° · x=7 (87.5%)</text>
      <text x="642" y="211" text-anchor="end" font-family="SF Mono, monospace" font-size="8.8" fill="#5b21b6">z*=+1.15 · φ′=.016</text>

      <!-- 342 deg top-left -->
      <line x1="#{fmt(p342[0] - 5)}" y1="#{fmt(p342[1] - 4)}" x2="636" y2="160" stroke="#d97706" stroke-width="1.2"/>
      <rect x="524" y="142" width="114" height="32" rx="6" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="581" y="156" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" font-weight="700" fill="#b45309">342° · x=19 (95%)</text>
      <text x="581" y="169" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.6" fill="#78350f">z*=+1.645 · φ′=.0025</text>

      <!-- Bottom Right Reciprocal Mirror Bar -->
      <rect x="532" y="468" width="406" height="36" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="735" y="484" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#065f46">Reciprocal Mirror: φ(1/x) = 1 − φ(x)  &amp;  z*(1/x) = −z*(x)</text>
      <text x="735" y="498" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#047857">Derivative Ratio Across Mirror Diameter: φ′(1/x) / φ′(x) = x²</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_03_newsvendor_function_tangent_and_argand.svg"), svg)
end

# ==============================================================================
# FIGURE 1.4 — Why ANY Rational Fraction Creates Directly Proportional Circles
# ==============================================================================
def build_fig_04
  # Left Panel: Apollonius Circles around z1 = -3 (x = 186), z2 = -2 (x = 306), y = 248 (120px = 1 unit)
  z1x = 186.0; z2x = 306.0; ay = 248.0
  # Point P on k=0.5 circle (center 146, 248, r=80) at angle -58 deg:
  p_ang = -58.0 * Math::PI / 180.0
  px = 146.0 + 80.0 * Math.cos(p_ang)
  py = 248.0 + 80.0 * Math.sin(p_ang)

  # Right Panel: Wide separation between Input Circle (icx=564, r=52) & Output Circle (ocx=852, r=52)
  # Gap between rims: 564+52=616 to 852-52=800 -> 184px of wide-open whitespace!
  icx = 564.0; icy = 232.0; ir_out = 52.0; ir_in = 30.0
  ocx = 852.0; ocy = 232.0; or_out = 52.0; or_in = 30.0

  th = 45.0 * Math::PI / 180.0 # +45 deg
  zx = icx + ir_out * Math.cos(th); zy = icy - ir_out * Math.sin(th)
  # Output w sits at angle -45 deg on inner circle (radius 30)
  wx = ocx + or_in * Math.cos(-th); wy = ocy - or_in * Math.sin(-th)
  # Derivative vector f'(z) at angle pi - 2*theta = 90 deg (straight UP!) — crystal clear!
  dx2 = wx; dy2 = wy - 36.0

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" role="img" aria-label="Three mechanisms proving any rational fraction creates directly proportional Argand circles on Phi">
      <defs>
        <marker id="arrDark" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto">
          <path d="M 0 1 L 10 5 L 0 9 z" fill="#0f172a"/>
        </marker>
        <marker id="arrCrimson" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto">
          <path d="M 0 1 L 10 5 L 0 9 z" fill="#be123c"/>
        </marker>
      </defs>
      <rect width="960" height="470" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16.5" font-weight="700" fill="#0f172a">Figure 1.4 — Why ANY Rational Fraction Generates Directly Proportional Argand Circles on Φ</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Mechanism A: Apollonius ratio |z − z₁|/|z − z₂| = k. Mechanisms B &amp; C: Pole-to-asymptote inversion with constant |f′| and 1 : k conjugacy.</text>

      <!-- LEFT PANEL: APOLLONIUS CIRCLES -->
      <rect x="24" y="72" width="444" height="376" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#0369a1">A. Apollonius Ratio Circles: |f(z)| = |z − z₁| / |z − z₂| = k</text>

      <!-- Real axis & k=1 bisector -->
      <line x1="42" y1="#{fmt(ay)}" x2="450" y2="#{fmt(ay)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="246" y1="112" x2="246" y2="346" stroke="#0f172a" stroke-width="2" stroke-dasharray="6 4"/>

      <!-- Apollonius circles -->
      <circle cx="146" cy="#{fmt(ay)}" r="80" fill="rgba(5,150,105,0.08)" stroke="#059669" stroke-width="2.2"/>
      <circle cx="174" cy="#{fmt(ay)}" r="40" fill="rgba(5,150,105,0.12)" stroke="#059669" stroke-width="1.6" stroke-dasharray="4 3"/>
      <circle cx="346" cy="#{fmt(ay)}" r="80" fill="rgba(190,18,60,0.08)" stroke="#be123c" stroke-width="2.2"/>
      <circle cx="321" cy="#{fmt(ay)}" r="45" fill="rgba(190,18,60,0.12)" stroke="#be123c" stroke-width="1.6" stroke-dasharray="4 3"/>

      <!-- Distance ratio witness triangle from P on k=0.5 circle to z1 and z2 -->
      <line x1="#{fmt(px)}" y1="#{fmt(py)}" x2="#{fmt(z1x)}" y2="#{fmt(ay)}" stroke="#047857" stroke-width="1.8"/>
      <line x1="#{fmt(px)}" y1="#{fmt(py)}" x2="#{fmt(z2x)}" y2="#{fmt(ay)}" stroke="#d97706" stroke-width="1.8" stroke-dasharray="4 2"/>
      <circle cx="#{fmt(px)}" cy="#{fmt(py)}" r="5" fill="#0f172a" stroke="#ffffff" stroke-width="1.6"/>
      <!-- Clean pill for P strictly above & left of arc -->
      <rect x="60" y="144" width="114" height="20" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="117" y="157.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0f172a">P (d₁ / d₂ = 0.5)</text>
      <line x1="174" y1="158" x2="#{fmt(px - 5)}" y2="#{fmt(py - 4)}" stroke="#0f172a" stroke-width="1"/>
      <text x="168" y="216" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#047857">d₁</text>
      <text x="260" y="206" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#b45309">d₂</text>

      <!-- Zero z1 & Pole z2 dots + crisp opaque white label pills -->
      <circle cx="#{fmt(z1x)}" cy="#{fmt(ay)}" r="5.8" fill="#059669" stroke="#ffffff" stroke-width="2"/>
      <circle cx="#{fmt(z2x)}" cy="#{fmt(ay)}" r="5.8" fill="#be123c" stroke="#ffffff" stroke-width="2"/>
      <rect x="148" y="261" width="76" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#6ee7b7" stroke-width="0.9"/>
      <text x="186" y="274" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#047857">Zero z₁ = −3</text>
      <rect x="268" y="261" width="76" height="19" rx="5" fill="#ffffff" fill-opacity="0.96" stroke="#fda4af" stroke-width="0.9"/>
      <text x="306" y="274" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#be123c">Pole z₂ = −2</text>

      <!-- Top & bottom pills -->
      <rect x="44" y="112" width="122" height="22" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="105" y="127" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#047857">k = 0.5 (shrink)</text>

      <rect x="322" y="112" width="128" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="386" y="127" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#be123c">k = 2.0 (stretch)</text>

      <rect x="200" y="346" width="92" height="22" rx="6" fill="#f1f5f9" stroke="#94a3b8" stroke-width="1"/>
      <text x="246" y="361" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#0f172a">k = 1 line</text>

      <!-- Bottom Apollonius formula bar -->
      <rect x="42" y="384" width="408" height="48" rx="9" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.1"/>
      <text x="246" y="403" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#0f172a">Center C(k) = (z₁ − k²z₂) / (1 − k²)</text>
      <text x="246" y="421" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.2" font-weight="700" fill="#0369a1">Radius ρ(k) = k·|z₁ − z₂| / |1 − k²|</text>

      <!-- RIGHT PANEL: POLE TO ASYMPTOTE INVERSION & 1:k CONJUGACY -->
      <rect x="492" y="72" width="444" height="376" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="510" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#047857">B &amp; C. Pole Circle → Asymptote Circle + Tangent −2θ Spin</text>

      <!-- Input Plane around Pole z_pole (icx=564, r=52/30) -->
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

      <!-- Spacious Map arrow strictly in the 184px center channel -->
      <line x1="652" y1="#{fmt(icy)}" x2="764" y2="#{fmt(icy)}" stroke="#0f172a" stroke-width="2.2" marker-end="url(#arrDark)"/>
      <rect x="642" y="#{fmt(icy - 26)}" width="132" height="20" rx="5" fill="#f8fafc" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="708" y="#{fmt(icy - 12.5)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0f172a">f(z) = A + K/(z−z_p)</text>

      <!-- Output Plane around Asymptote A (ocx=852, r=52/30) -->
      <circle cx="#{fmt(ocx)}" cy="#{fmt(icy)}" r="#{fmt(or_out)}" fill="rgba(190,18,60,0.07)" stroke="#be123c" stroke-width="2"/>
      <circle cx="#{fmt(ocx)}" cy="#{fmt(icy)}" r="#{fmt(or_in)}" fill="rgba(2,132,199,0.09)" stroke="#0284c7" stroke-width="2" stroke-dasharray="5 3"/>
      <line x1="#{fmt(ocx)}" y1="#{fmt(ocy)}" x2="#{fmt(wx)}" y2="#{fmt(wy)}" stroke="#0284c7" stroke-width="2"/>
      <!-- Derivative tangent vector f'(z) pointing straight up from w (angle 90 deg = pi - 2*45 deg!) -->
      <line x1="#{fmt(wx)}" y1="#{fmt(wy)}" x2="#{fmt(dx2)}" y2="#{fmt(dy2)}" stroke="#be123c" stroke-width="2.4" marker-end="url(#arrCrimson)"/>
      <circle cx="#{fmt(ocx)}" cy="#{fmt(ocy)}" r="4.2" fill="#059669"/>
      <circle cx="#{fmt(wx)}" cy="#{fmt(wy)}" r="4.8" fill="#0284c7" stroke="#ffffff" stroke-width="1.6"/>

      <!-- Clean non-overlapping Output Circle badges placed OUTSIDE rims with leaders -->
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

      <!-- Bottom Conjugacy Card -->
      <rect x="510" y="356" width="408" height="76" rx="10" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1.2"/>
      <text x="714" y="376" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="11" font-weight="700" fill="#0369a1">Mechanism C — Universal 1 : k Direct-Proportion Conjugacy</text>
      <text x="714" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="10.5" font-weight="700" fill="#0c4a6e">ζ = k·z   ⇒   f̃_k(ζ) = k · f(ζ / k)</text>
      <text x="714" y="418" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10" fill="#047857">Every circle and landmark scales by k while slope f̃_k′(k·z) = f′(z) stays invariant.</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_04_apollonius_any_rational_fraction_circles.svg"), svg)
end

# ==============================================================================
# FIGURE 1.5 — Concentric Mobius Circles on Phi + 6-Fold Fractal Inside 12:72
# ==============================================================================
def build_fig_05
  sc = 152.0; ox = 266.0; oy = 264.0
  wx = ->(re) { ox + (re - 1.0) * sc }
  wy = ->(im) { oy - im * sc }

  # Right Panel: 12:72 Argand Clock with 3-level 7-disk 6-fold recursive fractal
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
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16.5" font-weight="700" fill="#0f172a">Figure 1.5 — Concentric Möbius Circles on Φ and the 6-Fold Fractal Inside the 12 : 72 Clock</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: Exact w-plane images of |z| = 1, 2 (vertical line Re(w) = 1.25), 3, 6, 12 with orbit to z₊. Right: 400-circle 6-fold fractal (D ≈ 1.7712).</text>

      <!-- LEFT PANEL: EXACT w-PLANE MOBIUS IMAGES -->
      <rect x="24" y="72" width="474" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#0369a1">A. Exact w-Plane Images of Concentric Circles |z| = R</text>

      <!-- Plot Frame -->
      <rect x="44" y="112" width="434" height="304" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      <line x1="44" y1="#{fmt(oy)}" x2="478" y2="#{fmt(oy)}" stroke="#64748b" stroke-width="1.4"/>
      <line x1="#{fmt(wx.call(0.0))}" y1="112" x2="#{fmt(wx.call(0.0))}" y2="416" stroke="#94a3b8" stroke-width="1.2" stroke-dasharray="3 3"/>
      #{[0.0, 0.5, 1.0, 1.5, 2.0].map { |rv| "<text x='#{fmt(wx.call(rv))}' y='429' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.5' fill='#475569'>#{rv}</text>" }.join("\n      ")}

      <!-- Image Circles -->
      <circle cx="#{fmt(wx.call(0.6))}" cy="#{fmt(oy)}" r="#{fmt(0.6 * sc)}" fill="rgba(5,150,105,0.06)" stroke="#059669" stroke-width="2.2"/>
      <circle cx="#{fmt(wx.call(5.0 / 3.0))}" cy="#{fmt(oy)}" r="#{fmt((1.0 / 3.0) * sc)}" fill="rgba(2,132,199,0.08)" stroke="#0284c7" stroke-width="2.2"/>
      <circle cx="#{fmt(wx.call(0.9375))}" cy="#{fmt(oy)}" r="#{fmt(0.1875 * sc)}" fill="rgba(13,148,136,0.09)" stroke="#0d9488" stroke-width="1.8"/>
      <circle cx="#{fmt(wx.call(0.9857))}" cy="#{fmt(oy)}" r="#{fmt(0.0857 * sc)}" fill="rgba(124,58,237,0.12)" stroke="#7c3aed" stroke-width="1.8"/>

      <!-- |z| = 2 EXACT VERTICAL STRAIGHT LINE Re(w) = 1.25 -->
      <line x1="#{fmt(wx.call(1.25))}" y1="112" x2="#{fmt(wx.call(1.25))}" y2="416" stroke="#be123c" stroke-width="2.5" stroke-dasharray="6 4"/>

      <!-- Attracting orbit arcs -->
      <path d="M #{fmt(wx.call(0.0))} #{fmt(oy)} Q #{fmt(wx.call(0.75))} #{fmt(oy - 54)} #{fmt(wx.call(1.5))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="2.0"/>
      <path d="M #{fmt(wx.call(1.5))} #{fmt(oy)} Q #{fmt(wx.call(1.39))} #{fmt(oy + 28)} #{fmt(wx.call(1.2857))} #{fmt(oy)}" fill="none" stroke="#d97706" stroke-width="2.0"/>

      <!-- Key w-plane points -->
      <circle cx="#{fmt(wx.call(1.0))}" cy="#{fmt(oy)}" r="4.5" fill="#7c3aed" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.25))}" cy="#{fmt(oy)}" r="4.8" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.25))}" cy="#{fmt(wy.call(-0.25))}" r="4.5" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.3028))}" cy="#{fmt(oy)}" r="5.5" fill="#d97706" stroke="#ffffff" stroke-width="1.8"/>
      <circle cx="#{fmt(wx.call(1.5))}" cy="#{fmt(oy)}" r="4.5" fill="#d97706" stroke="#ffffff" stroke-width="1.5"/>
      <circle cx="#{fmt(wx.call(1.2))}" cy="#{fmt(oy)}" r="4.5" fill="#ffffff" stroke="#0f172a" stroke-width="2"/>

      <!-- Left Labels -->
      <rect x="52" y="120" width="136" height="24" rx="6" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="120" y="136" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#047857">|z| = 3 → [0, 1.2]</text>

      <rect x="314" y="120" width="156" height="34" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="392" y="134" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#be123c">|z| = 2 (hits pole −2)</text>
      <text x="392" y="148" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" fill="#881337">Unrolls to Re(w) = 1.25</text>

      <rect x="344" y="176" width="126" height="24" rx="6" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="407" y="192" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.6" font-weight="700" fill="#0369a1">|z| = 1 → [4/3, 2]</text>

      <!-- f(2i) callout routed cleanly BELOW the blue |z|=1 circle into open space! -->
      <line x1="#{fmt(wx.call(1.25) + 5)}" y1="#{fmt(wy.call(-0.25) + 4)}" x2="334" y2="332" stroke="#be123c" stroke-width="1.2"/>
      <rect x="328" y="328" width="138" height="22" rx="6" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="397" y="342.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#be123c">f(2i) = 1.25 − 0.25i</text>

      <rect x="52" y="366" width="176" height="40" rx="7" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="140" y="382" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#6d28d9">|z| = 6 &amp; 12 contract</text>
      <text x="140" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#5b21b6">tightly around w = 1</text>

      <rect x="292" y="366" width="178" height="40" rx="7" fill="#fffbeb" stroke="#fcd34d" stroke-width="1"/>
      <text x="381" y="382" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.6" font-weight="700" fill="#b45309">Orbit: 0 → 1.5 → 1.286 → z₊</text>
      <text x="381" y="397" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.1" fill="#78350f">Attractor z₊ ≈ 1.3028</text>

      <!-- Bottom Left Bar (comfortable 20px+ side margins) -->
      <rect x="42" y="442" width="438" height="32" rx="8" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="1"/>
      <text x="261" y="462" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#0f172a">f(z) = 1 + 1/(z + 2) is conformal on Φ: circles map to circles or lines</text>

      <!-- RIGHT PANEL: 6-FOLD FRACTAL INSIDE 12:72 CLOCK -->
      <rect x="514" y="72" width="442" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="532" y="96" font-family="Avenir Next, Helvetica, sans-serif" font-size="13" font-weight="700" fill="#047857">B. 400-Circle 6-Fold Fractal Seated Inside the 12 : 72 Clock</text>

      <!-- Outer 12:72 clock ring -->
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(big_r)}" fill="#fafcff" stroke="#0f172a" stroke-width="2.2"/>

      <!-- 399 recursive inner fractal circles -->
      #{fractal_circles.join("\n      ")}

      <!-- Crimson 1.5/9 vector at 45 deg -->
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(v45x)}" y2="#{fmt(v45y)}" stroke="#be123c" stroke-width="2.6"/>
      <circle cx="#{fmt(v45x)}" cy="#{fmt(v45y)}" r="4.5" fill="#be123c" stroke="#ffffff" stroke-width="1.5"/>
      <text x="#{fmt(v45x + 10)}" y="#{fmt(v45y - 6)}" font-family="SF Mono, monospace" font-size="9.3" font-weight="800" fill="#be123c">1.5/9</text>

      <!-- All 12 outer/inner fraction ticks -->
      #{clock_labels}

      <!-- Bottom Right Fractal Routes Summary (widened + crisp fit with generous padding) -->
      <rect x="524" y="432" width="422" height="44" rx="8" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1.1"/>
      <text x="735" y="449" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" font-weight="700" fill="#5b21b6">Route 2: 6-Fold 7-Disk Fractal (400 circles) · D = ln 7 / ln 3 ≈ 1.7712</text>
      <text x="735" y="466" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.9" fill="#4c1d95">Route 1: Degree-2 Julia Web  R_ε(z) = (z² − 9 + ε) / (z² − z − 6)</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_05_mobius_concentric_circles_and_fractal_bridge.svg"), svg)
end

build_fig_01
build_fig_02
build_fig_03
build_fig_04
build_fig_05

puts "Regenerated 5 visually refined SVG figures in #{FIG_DIR}:"
Dir.glob(File.join(FIG_DIR, "*.svg")).sort.each do |fp|
  puts "  - #{File.basename(fp)} (#{File.size(fp)} bytes)"
end
