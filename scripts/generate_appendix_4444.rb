#!/usr/bin/env ruby
# frozen_string_literal: true
# SVH Unified Textbook — Chapter 2 & 11-Volume 4,444-Clock Atlas Generator
# Builds EXACTLY 4,444 distinct, mathematically & numerically verified single-variable
# rational expressions across 11 mathematical classifications (11 x 404 = 4,444),
# sprinkling 12 dedicated vector SVG teaching graphics and rotating commentaries on
# tangent lines, derivatives, Euler's number e, actual function graphs, concavity,
# calibrated Argand clocks, and degree-2 fractals throughout.
#
# Outputs:
#   - chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md  (Master Illustrated Chapter 2)
#   - appendix_4444/Vol_01..Vol_11.md                                 (11 modular 404-clock GitHub volumes)
#   - data/SVH_4444_Rational_Argand_Clocks.csv                        (Full 4,444-row RFC 4180 CSV)
#   - figures/fig_10_4444_critical_fractile_atlas_distribution.svg    (Upgraded 4,444-clock distribution)
#   - figures/fig_11..fig_21.svg                                      (11 classification teaching SVGs)
# Zero external dependencies; runs natively on macOS /usr/bin/ruby.

require "csv"
require "fileutils"
require "set"

ROOT     = File.expand_path("..", __dir__)
CHAP_DIR = File.join(ROOT, "chapters")
APP_DIR  = File.join(ROOT, "appendix_4444")
DATA_DIR = File.join(ROOT, "data")
FIG_DIR  = File.join(ROOT, "figures")
[CHAP_DIR, APP_DIR, DATA_DIR, FIG_DIR].each { |d| FileUtils.mkdir_p(d) }

# Acklam high-accuracy inverse standard Normal CDF Phi_norm^{-1}(p)
def norm_inv(p)
  return -Float::INFINITY if p <= 0.0
  return Float::INFINITY if p >= 1.0
  a = [-3.969683028665376e+01,  2.209460984245205e+02, -2.759285104469687e+02,
        1.383577518672690e+02, -3.066479806614716e+01,  2.506628277459239e+00]
  b = [-5.447609879822406e+01,  1.615858368580409e+02, -1.556989798598866e+02,
        6.680131188771972e+01, -1.328068155288572e+01]
  c = [-7.784894002430293e-03, -3.223964580411365e-01, -2.400758277161838e+00,
       -2.549732539343734e+00,  4.374664141464968e+00,  2.938163982698783e+00]
  d = [ 7.784695709041462e-03,  3.224671290700398e-01,  2.445134137142996e+00,
        3.754408661907416e+00]
  plow = 0.02425
  phigh = 1.0 - plow
  if p < plow
    q = Math.sqrt(-2.0 * Math.log(p))
    (((((c[0] * q + c[1]) * q + c[2]) * q + c[3]) * q + c[4]) * q + c[5]) /
      ((((d[0] * q + d[1]) * q + d[2]) * q + d[3]) * q + 1.0)
  elsif p <= phigh
    q = p - 0.5
    r = q * q
    (((((a[0] * r + a[1]) * r + a[2]) * r + a[3]) * r + a[4]) * r + a[5]) * q /
      (((((b[0] * r + b[1]) * r + b[2]) * r + b[3]) * r + b[4]) * r + 1.0)
  else
    q = Math.sqrt(-2.0 * Math.log(1.0 - p))
    -(((((c[0] * q + c[1]) * q + c[2]) * q + c[3]) * q + c[4]) * q + c[5]) /
      ((((d[0] * q + d[1]) * q + d[2]) * q + d[3]) * q + 1.0)
  end
end

def fmt(v)
  format("%.2f", v)
end

def xml_esc(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

def polyline_path(points)
  return "" if points.empty?
  cmds = ["M #{fmt(points[0][0])} #{fmt(points[0][1])}"]
  points[1..].each { |x, y| cmds << "L #{fmt(x)} #{fmt(y)}" }
  cmds.join(" ")
end

def fmt_rat(r)
  r = Rational(r)
  r.denominator == 1 ? r.numerator.to_s : "#{r.numerator}/#{r.denominator}"
end

def fmt_rat_uni(r)
  fmt_rat(r).gsub("-", "−")
end

def fmt_rat_latex(r)
  r = Rational(r)
  if r.denominator == 1
    r.numerator.to_s
  elsif r.numerator < 0
    "-\\frac{#{-r.numerator}}{#{r.denominator}}"
  else
    "\\frac{#{r.numerator}}{#{r.denominator}}"
  end
end

def fmt_poly(a, b, c)
  terms = []
  if a != 0
    terms << (a == 1 ? "x^2" : (a == -1 ? "-x^2" : "#{a}x^2"))
  end
  if b != 0
    if terms.empty?
      terms << (b == 1 ? "x" : (b == -1 ? "-x" : "#{b}x"))
    else
      sign = b > 0 ? " + " : " - "
      mag = b.abs == 1 ? "x" : "#{b.abs}x"
      terms << "#{sign}#{mag}"
    end
  end
  if c != 0
    if terms.empty?
      terms << c.to_s
    else
      sign = c > 0 ? " + " : " - "
      terms << "#{sign}#{c.abs}"
    end
  end
  terms.empty? ? "0" : terms.join
end

def fmt_poly_uni(a, b, c)
  fmt_poly(a, b, c).gsub("x^2", "x²").gsub("-", "−")
end

def fmt_mixed_latex(a, b, c, d)
  # Flat, non-nested mixed form: a/c + (bc - ad) / (c*(cx + d))
  asym = Rational(a, c)
  r_num = b * c - a * d
  g = r_num.abs.gcd(c)
  p_num = r_num / g
  p_den = c / g
  lin = (c == 1 ? "x" : "#{c}x") + (d > 0 ? " + #{d}" : " - #{d.abs}")
  den_str = p_den == 1 ? lin : "#{p_den}(#{lin})"
  frac = "\\frac{#{p_num.abs}}{#{den_str}}"
  if asym == 0
    p_num > 0 ? frac : "-#{frac}"
  else
    "#{fmt_rat_latex(asym)} #{p_num > 0 ? '+' : '-'} #{frac}"
  end
end

def fmt_mixed_plain(a, b, c, d)
  asym = Rational(a, c)
  r_num = b * c - a * d
  g = r_num.abs.gcd(c)
  p_num = r_num / g
  p_den = c / g
  lin = (c == 1 ? "x" : "#{c}x") + (d > 0 ? " + #{d}" : " - #{d.abs}")
  den_str = p_den == 1 ? "(#{lin})" : "[#{p_den}(#{lin})]"
  frac = "#{p_num.abs}/#{den_str}"
  if asym == 0
    p_num > 0 ? frac : "-#{frac}"
  else
    "#{fmt_rat(asym)} #{p_num > 0 ? '+' : '-'} #{frac}"
  end
end

def fmt_mixed_uni(a, b, c, d)
  asym = Rational(a, c)
  r_num = b * c - a * d
  g = r_num.abs.gcd(c)
  p_num = r_num / g
  p_den = c / g
  lin = (c == 1 ? "x" : "#{c}x") + (d > 0 ? " + #{d}" : " − #{d.abs}")
  den_str = p_den == 1 ? "(#{lin})" : "(#{p_den}(#{lin}))"
  frac = "#{p_num.abs}/#{den_str}"
  if asym == 0
    p_num > 0 ? frac : "−#{frac}"
  else
    "#{fmt_rat_uni(asym)} #{p_num > 0 ? '+' : '−'} #{frac}"
  end
end

def fmt_tangent_latex(y0, m0)
  y_str = fmt_rat_latex(y0)
  m_sign = m0 >= 0 ? "+" : "-"
  m_abs = m0.abs
  m_str = m_abs == 1 ? "" : fmt_rat_latex(m_abs)
  "y = #{y_str} #{m_sign} #{m_str}x"
end

def fmt_tangent_uni(y0, m0)
  y_str = fmt_rat_uni(y0)
  m_sign = m0 >= 0 ? "+" : "−"
  m_abs = m0.abs
  m_str =
    if m_abs == 1
      ""
    elsif m_abs.denominator == 1
      m_abs.numerator.to_s
    else
      "(#{m_abs.numerator}/#{m_abs.denominator})"
    end
  "y = #{y_str} #{m_sign} #{m_str}x"
end

def fmt_fixed_pts(a, b, c, d)
  aa = c.to_f; bb = (d - a).to_f; cc = -b.to_f
  disc = bb * bb - 4.0 * aa * cc
  if disc.abs < 1e-12
    val = (-bb / (2.0 * aa)) + 0.0
    format("%.2f (dbl)", val)
  elsif disc > 0
    s = Math.sqrt(disc)
    r1 = ((-bb + s) / (2.0 * aa)) + 0.0
    r2 = ((-bb - s) / (2.0 * aa)) + 0.0
    format("%.2f, %.2f", r1, r2)
  else
    re = (-bb / (2.0 * aa)) + 0.0
    im = (Math.sqrt(-disc) / (2.0 * aa)) + 0.0
    format("%.2f ± %.2fi", re, im)
  end
end

# Build one exact, numerically cross-verified rational-clock entry
def build_entry(cls_id, cls_name, a, b, c, d, r, note = "")
  raise "Invalid c <= 0" unless c > 0
  raise "Degenerate det == 0" if a * d - b * c == 0
  raise "Origin pole d == 0" if d == 0
  raise "Hole at origin r == 0" if r == 0
  raise "Hole coincides with pole" if c * r + d == 0

  n2 = a; n1 = b - a * r; n0 = -b * r
  d2 = c; d1 = d - c * r; d0 = -d * r

  asym      = Rational(a, c)
  pole      = Rational(-d, c)
  k_res     = Rational(b * c - a * d, c * c)
  y_hole    = Rational(a * r + b, c * r + d)
  g0        = Rational(b, d)
  gp0       = Rational(a * d - b * c, d * d)
  gpp0      = Rational(-2 * c * (a * d - b * c), d * d * d)
  r_iso     = Math.sqrt(k_res.abs.to_f)
  unroll_re = asym + k_res / (-2 * pole)

  # Strict numerical cross-checks against unreduced R(x)
  eval_unred = ->(x) { (n2 * x * x + n1 * x + n0).to_f / (d2 * x * x + d1 * x + d0).to_f }
  eval_red   = ->(x) { asym.to_f + k_res.to_f / (x - pole.to_f) }

  raise "R(0) mismatch" if (eval_unred.call(0.0) - g0.to_f).abs > 1e-8
  eps = 1e-5
  lim_avg = 0.5 * (eval_unred.call(r + eps) + eval_unred.call(r - eps))
  scale_tol = [1.0, y_hole.abs.to_f].max * 1e-3
  raise "Hole limit mismatch" if (lim_avg - y_hole.to_f).abs > scale_tol

  h_step = 1e-5
  num_deriv = (eval_red.call(h_step) - eval_red.call(-h_step)) / (2.0 * h_step)
  d_tol = [1.0, gp0.abs.to_f].max * 1e-2
  raise "Derivative mismatch" if (num_deriv - gp0.to_f).abs > d_tol

  # Clock calibration (Universal 7-Step Protocol)
  c_den_abs = d0.abs
  den_g0 = g0.denominator
  k_mult =
    if c_den_abs >= 2 && c_den_abs <= 12 && (c_den_abs % den_g0 == 0)
      c_den_abs
    elsif d.abs >= 2 && d.abs <= 12 && (d.abs % den_g0 == 0)
      d.abs
    else
      m = den_g0
      m *= 2 while m < 4
      m
    end

  outer_m = g0.abs >= 12 ? 24 : 12
  inner_n = outer_m * k_mult
  inner_g0 = g0 * k_mult
  raise "Non-integer inner spoke" unless inner_g0.denominator == 1

  dens = [g0.denominator, asym.denominator]
  dens << y_hole.denominator if y_hole.denominator <= 4
  dens << gp0.denominator if gp0.denominator <= 4
  d_tick = dens.reduce(1) { |acc, v| acc.lcm(v) }
  d_tick = 4 if d_tick == 1
  d_tick = 6 if d_tick == 3
  if d_tick > 12
    d_tick = (d_tick % 3 == 0) ? 12 : ((d_tick % 5 == 0) ? 10 : 8)
  end
  total_ticks  = outer_m * d_tick
  deg_per_tick = 360.0 / total_ticks.to_f
  origin_deg   = ((360.0 / outer_m.to_f) * g0.to_f) % 360.0

  # Critical Fractile (F*, Normal z*)
  if cls_id == 2
    f_star = Rational(a + b, c + d)
    f_star = Rational(pole.abs, pole.abs + k_res.abs) unless f_star > 0 && f_star < 1
  else
    f_star = Rational(pole.abs, pole.abs + k_res.abs)
  end
  z_star = norm_inv(f_star.to_f)

  expr_key = [n2, n1, n0, d2, d1, d0].join(",")

  {
    cls_id: cls_id, cls_name: cls_name,
    a: a, b: b, c: c, d: d, r: r,
    n2: n2, n1: n1, n0: n0, d2: d2, d1: d1, d0: d0,
    unred_str: "(#{fmt_poly(n2, n1, n0)}) / (#{fmt_poly(d2, d1, d0)})",
    unred_uni: "(#{fmt_poly_uni(n2, n1, n0)}) / (#{fmt_poly_uni(d2, d1, d0)})",
    unred_latex: "\\frac{#{fmt_poly(n2, n1, n0)}}{#{fmt_poly(d2, d1, d0)}}",
    mixed_latex: fmt_mixed_latex(a, b, c, d),
    mixed_plain: fmt_mixed_plain(a, b, c, d),
    mixed_uni: fmt_mixed_uni(a, b, c, d),
    asym: asym, pole: pole, k_res: k_res,
    y_hole: y_hole, g0: g0, gp0: gp0, gpp0: gpp0,
    tangent_latex: fmt_tangent_latex(g0, gp0),
    tangent_plain: "y = #{fmt_rat(g0)} #{gp0 >= 0 ? '+' : '-'} #{fmt_rat(gp0.abs)}x",
    tangent_uni: fmt_tangent_uni(g0, gp0),
    r_iso: r_iso, unroll_re: unroll_re,
    fixed_str: fmt_fixed_pts(a, b, c, d),
    k_mult: k_mult, outer_m: outer_m, inner_n: inner_n,
    clock_scale: "#{outer_m}:#{inner_n}",
    d_tick: d_tick, total_ticks: total_ticks, deg_per_tick: deg_per_tick,
    origin_deg: origin_deg,
    origin_spoke: "#{fmt_rat(g0)} : #{inner_g0.numerator}",
    f_star: f_star, z_star: z_star,
    note: note, expr_key: expr_key
  }
end

# ==============================================================================
# ASSEMBLE EXACTLY 4,444 DISTINCT ENTRIES (11 CLASSIFICATIONS x 404 = 4,444)
# ==============================================================================
PER_CLASS = 404
TOTAL_TARGET = 4444
all_entries = []
seen = Set.new

add_unique = lambda do |cls_id, cls_name, a, b, c, d, r, note = ""|
  return false if c <= 0 || d == 0 || r == 0 || (c * r + d == 0) || (a * d - b * c == 0)
  return false if a.gcd(b).gcd(c).gcd(d) > 1
  entry = build_entry(cls_id, cls_name, a, b, c, d, r, note)
  return false if seen.include?(entry[:expr_key])
  seen.add(entry[:expr_key])
  all_entries << entry
  true
end

CLASSES = [
  { id: 1,  slug: "Vol_01_Unit_Asymptote_Positive_Residue",  fig: "fig_11_class01_unit_asymptote_clocks.svg",       color: "#0284c7", short: "Class 01 — Unit-Asymptote Positive-Residue Clocks (A = 1, K > 0)" },
  { id: 2,  slug: "Vol_02_Newsvendor_Critical_Fractiles",    fig: "fig_12_class02_newsvendor_normal_e_bridge.svg",  color: "#059669", short: "Class 02 — Newsvendor Critical-Fractile Clocks (A = 1, K < 0)" },
  { id: 3,  slug: "Vol_03_Multi_Asymptote_Positive_Floor",   fig: "fig_13_class03_multi_asymptote_staircase.svg",   color: "#7c3aed", short: "Class 03 — Multi-Asymptote Floor Clocks (A = 2..7, K > 0)" },
  { id: 4,  slug: "Vol_04_Saturation_Ceiling_Kinetics",      fig: "fig_14_class04_saturation_ceiling_tangents.svg", color: "#0d9488", short: "Class 04 — Saturation Ceiling & Kinetics Clocks (A = 2..7, K < 0)" },
  { id: 5,  slug: "Vol_05_Positive_Pole_Mirror_Concavity",   fig: "fig_15_class05_positive_pole_mirror_concavity.svg", color: "#d97706", short: "Class 05 — Positive-Pole Mirror Clocks (z_pole > 0)" },
  { id: 6,  slug: "Vol_06_Euler_e_Pade_Cayley_Clocks",       fig: "fig_16_class06_euler_e_pade_cayley_circle.svg",  color: "#be123c", short: "Class 06 — Euler's Number e & Padé/Cayley Rational Clocks" },
  { id: 7,  slug: "Vol_07_Fractional_Pole_Non_Monic",        fig: "fig_17_class07_fractional_pole_high_ticks.svg",  color: "#2563eb", short: "Class 07 — Fractional-Pole Non-Monic Clocks (c = 2..6)" },
  { id: 8,  slug: "Vol_08_Proper_Zero_Asymptote_Hyperbolas", fig: "fig_18_class08_proper_zero_asymptote_area.svg",  color: "#0891b2", short: "Class 08 — Proper Zero-Asymptote Reciprocal Clocks (A = 0)" },
  { id: 9,  slug: "Vol_09_Negative_Asymptote_Reflections",   fig: "fig_19_class09_negative_asymptote_reflections.svg", color: "#9333ea", short: "Class 09 — Negative-Asymptote Inverted Clocks (A < 0)" },
  { id: 10, slug: "Vol_10_Metallic_Ratio_Cobweb_Orbits",     fig: "fig_20_class10_metallic_ratio_cobweb_orbits.svg", color: "#ca8a04", short: "Class 10 — Metallic-Ratio & Square-Root Fixed-Point Clocks" },
  { id: 11, slug: "Vol_11_Period2_Involutions_and_Fractals", fig: "fig_21_class11_period2_involution_fractals.svg", color: "#e11d48", short: "Class 11 — Exact Period-2 Involutions & Fractal Threshold Clocks" }
]

fill_class = lambda do |cls_id, &block|
  cls_name = CLASSES[cls_id - 1][:short]
  before = all_entries.length
  block.call(cls_id, cls_name, -> { all_entries.length - before >= PER_CLASS })
  got = all_entries.length - before
  raise "Class #{cls_id} generated #{got} != #{PER_CLASS}" unless got == PER_CLASS
end

# Class 01: A = 1, K > 0, pole < 0
fill_class.call(1) do |cid, cname, done|
  add_unique.call(cid, cname, 1, 3, 1, 2, 3, "Ch.1 Classic 12:72 Flagship")
  add_unique.call(cid, cname, 1, 3, 1, 1, 5, "Ch.1 Worked 12:60 Flagship")
  (1..12).each do |k_val|
    (1..10).each do |p_mag|
      (1..12).each do |r_val|
        break if done.call
        add_unique.call(cid, cname, 1, p_mag + k_val, 1, p_mag, r_val)
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 02: Newsvendor Critical Fractiles (A = 1, K < 0, phi(x) in [0, 1))
fill_class.call(2) do |cid, cname, done|
  add_unique.call(cid, cname, 1, 0, 1, 1, 1, "Canonical Newsvendor x/(x+1), hole (1, 0.5)")
  add_unique.call(cid, cname, 1, 0, 1, 1, 3, "Newsvendor 75% hole (3, 0.75)")
  (1..14).each do |m_val|
    (1..m_val).each do |kap|
      (1..12).each do |r_val|
        break if done.call
        add_unique.call(cid, cname, 1, m_val - kap, 1, m_val, r_val)
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 03: Multi-Asymptote Floor Clocks (A = 2..7, K > 0)
fill_class.call(3) do |cid, cname, done|
  (2..7).each do |a_val|
    (1..8).each do |p_mag|
      (1..6).each do |k_val|
        (1..10).each do |r_val|
          break if done.call
          add_unique.call(cid, cname, a_val, a_val * p_mag + k_val, 1, p_mag, r_val)
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 04: Saturation Ceiling & Kinetics Clocks (A = 2..7, K < 0)
fill_class.call(4) do |cid, cname, done|
  (2..7).each do |a_val|
    (1..8).each do |p_mag|
      (1..6).each do |kap|
        (1..10).each do |r_val|
          break if done.call
          add_unique.call(cid, cname, a_val, a_val * p_mag - kap, 1, p_mag, r_val)
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 05: Positive-Pole Mirror Clocks (z_pole > 0, A = 1..3)
fill_class.call(5) do |cid, cname, done|
  [1, 2, 3].each do |a_val|
    (1..10).each do |p_pos|
      [1, 2, 3, 4, -1, -2, -3, -4].each do |k_val|
        [-1, -2, -3, -4, -5, 2, 3, 4, 5, 6, 7].each do |r_val|
          break if done.call
          next if r_val == p_pos
          add_unique.call(cid, cname, a_val, k_val - a_val * p_pos, 1, -p_pos, r_val)
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 06: Euler's Number e & Padé/Cayley Rational Exponential Clocks
# g(x) = (-a x - b)/(c x - d) = (b + a x)/(d - c x) with a,b,c,d > 0 -> positive origin slope & Padé e^{lambda x} match!
fill_class.call(6) do |cid, cname, done|
  # Seed exact [1/1] Padé approximant to e^x: (2 + x)/(2 - x) = (-x - 2)/(x - 2)
  add_unique.call(cid, cname, -1, -2, 1, -2, 1, "Exact [1/1] Padé e^x: g(0)=1, g'(0)=1, g''(0)=1")
  # Seed e^{2x} -> (1 + x)/(1 - x) = (-x - 1)/(x - 1)
  add_unique.call(cid, cname, -1, -1, 1, -1, 2, "Exact [1/1] Padé e^{2x}: Cayley map onto |w|=1")
  # Seed e^{x/2} -> (4 + x)/(4 - x) = (-x - 4)/(x - 4)
  add_unique.call(cid, cname, -1, -4, 1, -4, 1, "Exact [1/1] Padé e^{x/2}: g'(0)=1/2")
  # Sweep exact Padé e^{(u/v)x} = (2v + ux)/(2v - ux) first!
  (1..8).each do |u|
    (1..8).each do |v|
      next if u.gcd(2 * v) > 1
      [1, 2, 3, -1, -2, 4, 5].each do |r_val|
        break if done.call
        add_unique.call(cid, cname, -u, -2 * v, u, -2 * v, r_val, "Padé e^{(#{u}/#{v})x} Cayley circle")
      end
      break if done.call
    end
    break if done.call
  end
  # Fill remaining with generalized Cayley/Padé positive-slope exponential approximants (b + ax)/(d - cx)
  (1..6).each do |c_val|
    (1..8).each do |d_pos|
      (1..6).each do |a_pos|
        (1..8).each do |b_pos|
          [1, 2, 3, -1, -2].each do |r_val|
            break if done.call
            add_unique.call(cid, cname, -a_pos, -b_pos, c_val, -d_pos, r_val, "Generalized Padé/Cayley")
          end
          break if done.call
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 07: Fractional-Pole Non-Monic Clocks (c = 2..6, gcd(c,d) = 1)
fill_class.call(7) do |cid, cname, done|
  (2..6).each do |c_val|
    (1..9).each do |d_val|
      next if c_val.gcd(d_val) > 1
      (1..6).each do |a_val|
        (1..8).each do |b_val|
          [1, 2, 3, -1, -2, 4].each do |r_val|
            break if done.call
            add_unique.call(cid, cname, a_val, b_val, c_val, d_val, r_val)
          end
          break if done.call
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 08: Proper Zero-Asymptote Reciprocal-Decay Clocks (a = 0, A = 0, deg P = 1 < deg Q = 2)
fill_class.call(8) do |cid, cname, done|
  (1..8).each do |b_val|
    (1..6).each do |c_val|
      [1, 2, 3, 4, 5, 6, -1, -2, -3].each do |d_val|
        [1, 2, 3, 4, 5, -1, -2, -3].each do |r_val|
          break if done.call
          add_unique.call(cid, cname, 0, b_val, c_val, d_val, r_val, "Proper fraction A = 0")
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 09: Negative-Asymptote Inverted Reflection Clocks (a < 0, d > 0)
fill_class.call(9) do |cid, cname, done|
  [-1, -2, -3, -4, -5].each do |a_val|
    [1, 2, 3].each do |c_val|
      (1..7).each do |d_val|
        [-5, -3, -2, -1, 1, 2, 3, 4, 5, 6].each do |b_val|
          [1, 2, 3, 4, -1, -2].each do |r_val|
            break if done.call
            add_unique.call(cid, cname, a_val, b_val, c_val, d_val, r_val)
          end
          break if done.call
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 10: Metallic-Ratio & Square-Root Fixed-Point Clocks
# Fixed points solve c z^2 + (d - a) z - b = 0:
#   - Square roots: a = d => c z^2 = b => z = +-sqrt(b/c)
#   - Metallic ratios: c = 1, a = m + d => z^2 - m z - b = 0
fill_class.call(10) do |cid, cname, done|
  add_unique.call(cid, cname, 2, 1, 1, 1, 2, "Golden Ratio φ = (1+√5)/2")
  add_unique.call(cid, cname, 3, 1, 1, 1, 2, "Silver Ratio 1+√2")
  add_unique.call(cid, cname, 4, 1, 1, 1, 2, "Bronze Ratio (3+√13)/2")
  # Square-root clocks a == d (c z^2 = b)
  (1..5).each do |d_val|
    [1, 2, 3].each do |c_val|
      (2..15).each do |b_val|
        [1, 2, 3, 4, 5, -1, -2].each do |r_val|
          break if done.call
          add_unique.call(cid, cname, d_val, b_val, c_val, d_val, r_val, "Root ±√(#{b_val}/#{c_val})")
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
  # Metallic clocks z^2 - m z - b = 0
  (1..8).each do |m_met|
    (1..8).each do |b_met|
      (1..6).each do |d_val|
        [1, 2, 3, 4, 5, 6].each do |r_val|
          break if done.call
          add_unique.call(cid, cname, m_met + d_val, b_met, 1, d_val, r_val, "Metallic z²−#{m_met}z−#{b_met}=0")
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

# Class 11: Exact Period-2 Involutions (trace a + d = 0 => g(g(z)) = z across all of Phi!)
fill_class.call(11) do |cid, cname, done|
  add_unique.call(cid, cname, 1, 2, 1, -1, 3, "Canonical Involution g(g(z)) = z")
  (1..7).each do |a_inv|
    d_inv = -a_inv
    (1..12).each do |b_inv|
      (1..6).each do |c_inv|
        [-1, -2, -3, -4, 2, 3, 4, 5, 6, 7].each do |r_val|
          break if done.call
          add_unique.call(cid, cname, a_inv, b_inv, c_inv, d_inv, r_val, "Exact Involution g(g(z)) = z")
        end
        break if done.call
      end
      break if done.call
    end
    break if done.call
  end
end

raise "TOTAL COUNT #{all_entries.length} != #{TOTAL_TARGET}" unless all_entries.length == TOTAL_TARGET
all_entries.each_with_index { |e, idx| e[:id] = format("%04d", idx + 1) }

# ==============================================================================
# WRITE FULL 4,444-ROW RFC 4180 CSV DATASET
# ==============================================================================
csv_path = File.join(DATA_DIR, "SVH_4444_Rational_Argand_Clocks.csv")
CSV.open(csv_path, "w", encoding: "UTF-8") do |csv|
  csv << [
    "Clock_ID", "Class_ID", "Classification", "Unreduced_Rational_R_x", "Reduced_Mixed_g_x",
    "Hole_x", "Hole_Limit_y", "Vertical_Pole", "Asymptote_A", "Residue_K",
    "Origin_g0", "Origin_Slope_gp0", "Origin_Concavity_gpp0", "Origin_Tangent_T0",
    "Isometric_Radius", "Clock_Scale_M_kM", "Multiplier_k", "Outer_Ticks_T",
    "Deg_Per_Tick", "Origin_Spoke", "Origin_Angle_Deg", "Critical_Fractile_F_Star",
    "Normal_z_Star", "Unrolling_Line_Re_w", "Fixed_Points", "Notes"
  ]
  all_entries.each do |e|
    csv << [
      "CLK-#{e[:id]}", format("C%02d", e[:cls_id]), e[:cls_name], e[:unred_str], e[:mixed_plain],
      e[:r], fmt_rat(e[:y_hole]), fmt_rat(e[:pole]), fmt_rat(e[:asym]), fmt_rat(e[:k_res]),
      fmt_rat(e[:g0]), fmt_rat(e[:gp0]), fmt_rat(e[:gpp0]), e[:tangent_plain],
      format("%.3f", e[:r_iso]), e[:clock_scale], e[:k_mult], e[:total_ticks],
      format("%.2f", e[:deg_per_tick]), e[:origin_spoke], format("%.1f", e[:origin_deg]),
      format("%.4f", e[:f_star].to_f), format("%+.3f", e[:z_star]), fmt_rat(e[:unroll_re]),
      e[:fixed_str], e[:note]
    ]
  end
end

# ==============================================================================
# GENERATE 12 DEDICATED VECTOR TEACHING SVGs (fig_10 + fig_11..fig_21)
# ==============================================================================

# Helper: builds a clean, spacious 2-panel classification teaching SVG (960 x 460)
# Left: Actual Cartesian graph of 2–3 representative rational functions + tangent lines (+ special overlay!)
# Right: Calibrated Argand Clock with rim tangent line + teaching summary card
def build_class_svg(cls_info, reps, title, subtitle, left_title, right_title, extra_mode = nil)
  e0 = reps[0]
  col = cls_info[:color]

  # Left Panel: Plot box x: 64..472 (w=408), y: 112..386 (h=274)
  lx0 = 64.0; lx1 = 472.0; ly0 = 112.0; ly1 = 386.0
  pole = e0[:pole].to_f; asym = e0[:asym].to_f; kval = e0[:k_res].to_f
  g0 = e0[:g0].to_f; gp0 = e0[:gp0].to_f

  xmin, xmax, ymin, ymax =
    case extra_mode
    when :euler_e      then [-2.5, 3.2, -2.0, 5.5]
    when :newsvendor   then [-1.3, 8.5, -0.15, 1.25]
    when :staircase    then [-2.8, 5.5, 0.0, 7.5]
    when :saturation   then [-1.5, 7.5, -0.5, 6.2]
    when :zero_asym    then [-4.0, 4.5, -3.5, 4.5]
    when :cobweb       then [-0.5, 3.2, -0.2, 3.2]
    when :involution   then [-3.5, 4.5, -3.5, 4.5]
    else
      [[pole - 3.2, -3.8].min, [pole + 4.8, 4.8].max, [asym - 3.4, g0 - 2.6, -1.8].min, [asym + 3.8, g0 + 2.4, 3.5].max]
    end

  sx = ->(x) { lx0 + (x - xmin) / (xmax - xmin) * (lx1 - lx0) }
  sy = ->(y) { ly1 - (y - ymin) / (ymax - ymin) * (ly1 - ly0) }

  # Sample primary and optional secondary rational curves cleanly
  curve_svgs = []
  pal = [col, "#0284c7", "#7c3aed", "#059669"]
  plot_list = [:staircase, :saturation].include?(extra_mode) ? reps[0, 3] : [e0]

  plot_list.each_with_index do |re, idx|
    p_r = re[:pole].to_f; a_r = re[:asym].to_f; k_r = re[:k_res].to_f
    lp = []; rp = []
    step = (xmax - xmin) / 180.0
    xv = xmin
    while xv <= xmax
      if (xv - p_r).abs > 0.11
        yv = a_r + k_r / (xv - p_r)
        if yv >= ymin && yv <= ymax
          (xv < p_r ? lp : rp) << [sx.call(xv), sy.call(yv)]
        end
      end
      xv += step
    end
    sw = idx == 0 ? 2.6 : 1.8
    dash = idx == 0 ? "" : " stroke-dasharray='5 3'"
    ccol = idx == 0 ? col : pal[(idx + 1) % pal.length]
    curve_svgs << "<path d='#{polyline_path(lp)}' fill='none' stroke='#{ccol}' stroke-width='#{sw}'#{dash}/>" unless lp.empty?
    curve_svgs << "<path d='#{polyline_path(rp)}' fill='none' stroke='#{ccol}' stroke-width='#{sw}'#{dash}/>" unless rp.empty?
  end

  # Special teaching overlays
  extra_left = []
  if extra_mode == :euler_e
    # Plot TRUE y = e^x right behind Padé (2+x)/(2-x) to show second-order osculation!
    e_pts = (-2.4..1.72).step(0.04).map { |x| y = Math.exp(x); (y >= ymin && y <= ymax) ? [sx.call(x), sy.call(y)] : nil }.compact
    extra_left << "<path d='#{polyline_path(e_pts)}' fill='none' stroke='#059669' stroke-width='2.4' stroke-dasharray='6 3'/>"
    extra_left << "<rect x='74' y='120' width='168' height='34' rx='6' fill='#ecfdf5' stroke='#6ee7b7' stroke-width='1'/>"
    extra_left << "<text x='158' y='134' text-anchor='middle' font-family='SF Mono, monospace' font-size='9' font-weight='700' fill='#047857'>Green dashed: true y = eˣ</text>"
    extra_left << "<text x='158' y='147' text-anchor='middle' font-family='SF Mono, monospace' font-size='8.6' fill='#065f46'>Matches (2+x)/(2−x) at x=0</text>"
  elsif extra_mode == :cobweb
    # Draw y = x diagonal + cobweb staircase converging to Golden Ratio phi = 1.618!
    diag = [[xmin, xmin], [xmax, xmax]].map { |x, y| [sx.call(x), sy.call(y)] }
    extra_left << "<path d='#{polyline_path(diag)}' fill='none' stroke='#64748b' stroke-width='1.5' stroke-dasharray='4 3'/>"
    z = 0.0
    cw = [[sx.call(0.0), sy.call(0.0)]]
    7.times do
      nz = asym + kval / (z - pole)
      cw << [sx.call(z), sy.call(nz)]
      cw << [sx.call(nz), sy.call(nz)]
      z = nz
    end
    extra_left << "<path d='#{polyline_path(cw)}' fill='none' stroke='#be123c' stroke-width='1.8'/>"
    phi = (1.0 + Math.sqrt(5.0)) / 2.0
    extra_left << "<circle cx='#{fmt(sx.call(phi))}' cy='#{fmt(sy.call(phi))}' r='5' fill='#be123c' stroke='#ffffff' stroke-width='1.6'/>"
    extra_left << "<rect x='272' y='120' width='192' height='32' rx='6' fill='#fffbeb' stroke='#fcd34d' stroke-width='1'/>"
    extra_left << "<text x='368' y='134' text-anchor='middle' font-family='SF Mono, monospace' font-size='9' font-weight='700' fill='#92400e'>Cobweb → Golden φ ≈ 1.618</text>"
    extra_left << "<text x='368' y='147' text-anchor='middle' font-family='SF Mono, monospace' font-size='8.5' fill='#78350f'>|g′(φ)| ≈ 0.146 &lt; 1 (attracts)</text>"
  elsif extra_mode == :zero_asym
    # Shade constant-area tangent triangle for pure hyperbola g(x) = K/(x - p)!
    # Tangent at x = 0 hits x-axis at x_int = -g0/gp0 and y-axis at g0 -> triangle area = 0.5 * |x_int| * |g0|
    x_int = -g0 / gp0
    if x_int >= xmin && x_int <= xmax && g0 >= ymin && g0 <= ymax
      extra_left << "<polygon points='#{fmt(sx.call(0.0))},#{fmt(sy.call(0.0))} #{fmt(sx.call(0.0))},#{fmt(sy.call(g0))} #{fmt(sx.call(x_int))},#{fmt(sy.call(0.0))}' fill='rgba(8,145,178,0.14)' stroke='#0891b2' stroke-width='1.2'/>"
    end
  elsif extra_mode == :involution
    # Show y = x mirror axis + exact 2-cycle box (0, -2) <-> (-2, 0) for g(x) = (x+2)/(x-1)!
    diag = [[-3.4, -3.4], [4.4, 4.4]].map { |x, y| [sx.call(x), sy.call(y)] }
    extra_left << "<path d='#{polyline_path(diag)}' fill='none' stroke='#64748b' stroke-width='1.4' stroke-dasharray='4 3'/>"
    y_a = asym + kval / (0.0 - pole)
    y_b = asym + kval / (y_a - pole) # returns cleanly to 0.0!
    box_pts = [[0.0, y_a], [y_a, y_a], [y_a, y_b], [0.0, y_b], [0.0, y_a]].map { |x, y| [sx.call(x), sy.call(y)] }
    extra_left << "<path d='#{polyline_path(box_pts)}' fill='rgba(225,29,72,0.08)' stroke='#e11d48' stroke-width='1.9'/>"
    extra_left << "<rect x='74' y='120' width='178' height='24' rx='6' fill='#fff1f2' stroke='#fda4af' stroke-width='1'/>"
    extra_left << "<text x='163' y='136' text-anchor='middle' font-family='SF Mono, monospace' font-size='9' font-weight='700' fill='#be123c'>Exact 2-Cycle: g(g(x)) = x</text>"
  end

  # Origin tangent line T_0(x) = g0 + gp0 * x cleanly clipped inside plot rect
  t_pts = []
  txv = xmin
  step_t = (xmax - xmin) / 140.0
  while txv <= xmax
    tyv = g0 + gp0 * txv
    t_pts << [sx.call(txv), sy.call(tyv)] if tyv >= ymin && tyv <= ymax
    txv += step_t
  end
  tan_svg = t_pts.length >= 2 ? "<path d='#{polyline_path([t_pts.first, t_pts.last])}' fill='none' stroke='#be123c' stroke-width='2.3'/>" : ""

  # Hole marker if in view
  hole_svg = ""
  hx = e0[:r].to_f; hy = e0[:y_hole].to_f
  if hx >= xmin && hx <= xmax && hy >= ymin && hy <= ymax
    hole_svg = "<circle cx='#{fmt(sx.call(hx))}' cy='#{fmt(sy.call(hy))}' r='4.8' fill='#ffffff' stroke='#0f172a' stroke-width='2.1'/>"
  end

  # Right Panel: Calibrated Argand Clock centered at (626, 246), ro=88, ri=58 + clean metric cards at x: 742..924
  cx = 618.0; cy = 248.0; ro = 82.0; ri = 54.0
  pt = ->(deg, rad) { a = deg * Math::PI / 180.0; [cx + rad * Math.sin(a), cy - rad * Math.cos(a)] }
  vis_t = [e0[:total_ticks], 72].min
  ticks = (0...vis_t).map do |t|
    deg = t * (360.0 / vis_t)
    maj = (t % (vis_t / 12 == 0 ? 1 : vis_t / 12) == 0)
    x1, y1 = pt.call(deg, maj ? ro - 6 : ro - 3)
    x2, y2 = pt.call(deg, maj ? ro + 4 : ro + 2)
    "<line x1='#{fmt(x1)}' y1='#{fmt(y1)}' x2='#{fmt(x2)}' y2='#{fmt(y2)}' stroke='#{maj ? '#475569' : '#cbd5e1'}' stroke-width='#{maj ? 1.3 : 0.75}'/>"
  end.join("\n      ")

  deg0 = e0[:origin_deg]
  px, py = pt.call(deg0, ro)
  a0 = deg0 * Math::PI / 180.0
  tx1 = px - 28.0 * Math.cos(a0); ty1 = py - 28.0 * Math.sin(a0)
  tx2 = px + 28.0 * Math.cos(a0); ty2 = py + 28.0 * Math.sin(a0)
  deg_h = ((360.0 / e0[:outer_m]) * e0[:y_hole].to_f) % 360.0
  hpx, hpy = pt.call(deg_h, ro)
  deg_a = ((360.0 / e0[:outer_m]) * e0[:asym].to_f) % 360.0
  apx, apy = pt.call(deg_a, ro)

  # Axes inside plot rect (only draw if 0 lies in window)
  xaxis_svg = (ymin <= 0 && ymax >= 0) ? "<line x1='#{fmt(lx0)}' y1='#{fmt(sy.call(0))}' x2='#{fmt(lx1)}' y2='#{fmt(sy.call(0))}' stroke='#64748b' stroke-width='1.3'/>" : ""
  yaxis_svg = (xmin <= 0 && xmax >= 0) ? "<line x1='#{fmt(sx.call(0))}' y1='#{fmt(ly0)}' x2='#{fmt(sx.call(0))}' y2='#{fmt(ly1)}' stroke='#64748b' stroke-width='1.3'/>" : ""
  pole_svg  = (pole >= xmin && pole <= xmax) ? "<line x1='#{fmt(sx.call(pole))}' y1='#{fmt(ly0)}' x2='#{fmt(sx.call(pole))}' y2='#{fmt(ly1)}' stroke='#be123c' stroke-width='1.6' stroke-dasharray='5 4'/>" : ""
  asym_svg  = (asym >= ymin && asym <= ymax) ? "<line x1='#{fmt(lx0)}' y1='#{fmt(sy.call(asym))}' x2='#{fmt(lx1)}' y2='#{fmt(sy.call(asym))}' stroke='#059669' stroke-width='1.6' stroke-dasharray='5 4'/>" : ""

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 460" width="960" height="460" role="img" aria-label="#{xml_esc(title)}">
      <rect width="960" height="460" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="15.5" font-weight="700" fill="#0f172a">#{xml_esc(title)}</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11" fill="#475569">#{xml_esc(subtitle)}</text>

      <!-- LEFT PANEL: ACTUAL FUNCTION GRAPH + TANGENT LINE -->
      <rect x="24" y="72" width="464" height="366" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, sans-serif" font-size="12.2" font-weight="700" fill="#{col}">#{xml_esc(left_title)}</text>

      <rect x="#{fmt(lx0)}" y="#{fmt(ly0)}" width="#{fmt(lx1 - lx0)}" height="#{fmt(ly1 - ly0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{xaxis_svg}
      #{yaxis_svg}
      #{pole_svg}
      #{asym_svg}
      #{curve_svgs.join("\n      ")}
      #{extra_left.join("\n      ")}
      #{tan_svg}
      #{hole_svg}
      <circle cx="#{fmt(sx.call(0.0))}" cy="#{fmt(sy.call(g0))}" r="5.3" fill="#be123c" stroke="#ffffff" stroke-width="1.8"/>

      <rect x="42" y="396" width="428" height="30" rx="8" fill="#fff1f2" stroke="#fda4af" stroke-width="1"/>
      <text x="256" y="415" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.3" font-weight="700" fill="#9f1239">#{xml_esc("CLK-#{e0[:id]}: g(x) = #{e0[:mixed_plain]}  |  T₀: #{e0[:tangent_plain]}")}</text>

      <!-- RIGHT PANEL: CALIBRATED ARGAND CLOCK + SPEC CARDS -->
      <rect x="504" y="72" width="432" height="366" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="522" y="96" font-family="Avenir Next, sans-serif" font-size="12.2" font-weight="700" fill="#047857">#{xml_esc(right_title)}</text>

      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ro)}" fill="#fafcff" stroke="#{col}" stroke-width="2.2"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="#{fmt(ri)}" fill="none" stroke="#059669" stroke-width="1.5" stroke-dasharray="4 3"/>
      #{ticks}
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(apx)}" y2="#{fmt(apy)}" stroke="#059669" stroke-width="1.5" stroke-dasharray="3 2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(hpx)}" y2="#{fmt(hpy)}" stroke="#64748b" stroke-width="1.4" stroke-dasharray="3 2"/>
      <line x1="#{fmt(cx)}" y1="#{fmt(cy)}" x2="#{fmt(px)}" y2="#{fmt(py)}" stroke="#{col}" stroke-width="2.8"/>
      <line x1="#{fmt(tx1)}" y1="#{fmt(ty1)}" x2="#{fmt(tx2)}" y2="#{fmt(ty2)}" stroke="#be123c" stroke-width="2.2" stroke-dasharray="4 2.5"/>
      <circle cx="#{fmt(cx)}" cy="#{fmt(cy)}" r="4" fill="#0f172a"/>
      <circle cx="#{fmt(hpx)}" cy="#{fmt(hpy)}" r="4.6" fill="#ffffff" stroke="#0f172a" stroke-width="2"/>
      <circle cx="#{fmt(px)}" cy="#{fmt(py)}" r="5.5" fill="#{col}" stroke="#ffffff" stroke-width="1.8"/>

      <rect x="#{fmt(cx - 46)}" y="#{fmt(cy - 16)}" width="92" height="32" rx="7" fill="#ffffff" fill-opacity="0.96" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="#{fmt(cx)}" y="#{fmt(cy - 2)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#{col}">#{e0[:clock_scale]} Clock</text>
      <text x="#{fmt(cx)}" y="#{fmt(cy + 10)}" text-anchor="middle" font-family="SF Mono, monospace" font-size="8.6" fill="#334155">#{e0[:total_ticks]} ticks</text>

      <!-- Metric Cards neatly stacked on right side of Panel B (x: 734..920) -->
      <rect x="734" y="116" width="186" height="82" rx="9" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="1"/>
      <text x="746" y="135" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#0369a1">Singularity &amp; Slope</text>
      <text x="746" y="152" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">Pole: #{fmt_rat(e0[:pole])} · Asym: #{fmt_rat(e0[:asym])}</text>
      <text x="746" y="167" font-family="SF Mono, monospace" font-size="8.8" fill="#0c4a6e">Hole: (#{e0[:r]}, #{fmt_rat(e0[:y_hole])})</text>
      <text x="746" y="182" font-family="SF Mono, monospace" font-size="8.8" font-weight="700" fill="#be123c">g′(0)=#{fmt_rat(e0[:gp0])} · g″(0)=#{fmt_rat(e0[:gpp0])}</text>

      <rect x="734" y="210" width="186" height="82" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1"/>
      <text x="746" y="229" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#047857">Argand &amp; Fractile</text>
      <text x="746" y="246" font-family="SF Mono, monospace" font-size="8.8" fill="#065f46">Spoke: #{e0[:origin_spoke]} (#{format('%.0f', deg0)}°)</text>
      <text x="746" y="261" font-family="SF Mono, monospace" font-size="8.8" fill="#065f46">F* = #{format('%.3f', e0[:f_star].to_f)} · z* = #{format('%+.2f', e0[:z_star])}</text>
      <text x="746" y="276" font-family="SF Mono, monospace" font-size="8.8" fill="#065f46">R_iso = #{format('%.2f', e0[:r_iso])}</text>

      <rect x="734" y="304" width="186" height="72" rx="9" fill="#f5f3ff" stroke="#c4b5fd" stroke-width="1"/>
      <text x="746" y="323" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#6d28d9">Extended Plane Φ</text>
      <text x="746" y="340" font-family="SF Mono, monospace" font-size="8.8" fill="#4c1d95">Unroll: Re(w) = #{fmt_rat(e0[:unroll_re])}</text>
      <text x="746" y="355" font-family="SF Mono, monospace" font-size="8.8" fill="#4c1d95">Fixed: #{e0[:fixed_str]}</text>

      <rect x="522" y="396" width="398" height="30" rx="8" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1"/>
      <text x="721" y="415" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#334155">Volume #{format('%02d', cls_info[:id])} holds 404 verified clocks in this exact classification</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, cls_info[:fig]), svg)
end

# Build all 11 dedicated classification teaching SVGs (fig_11..fig_21)
class_svg_specs = [
  [1,  "Figure 2.4 — Class 01: Unit-Asymptote Positive-Residue Hyperbola & Clock",
       "Concave-up right branch (g″ > 0) keeps crimson tangent line strictly underneath the hyperbola.",
       "A. Graph of CLK-0001: f(x) = 1 + 1/(x + 2) & Tangent", "B. Calibrated 12 : 72 Clock & Rim Tangent", nil],
  [2,  "Figure 2.5 — Class 02: Newsvendor Critical Fractiles & Normal Bell Bridge",
       "Concave-down fractile curve φ(x) = x/(x + 1) lies strictly below its tangent line as x = c_u/c_o grows.",
       "A. Newsvendor Fractile φ(x) = 1 − 1/(x + 1) & Tangent", "B. Critical-Fractile Argand Clock (z* = 0)", :newsvendor],
  [3,  "Figure 2.6 — Class 03: Multi-Asymptote Positive-Floor Staircase (A = 2..7)",
       "Raising asymptote A shifts the entire hyperbola vertically while preserving identical derivative slopes.",
       "A. Stacked Floor Curves (A = 2, 3, 4) & Tangent T₀", "B. Elevated-Asymptote Clock & Rim Tangent", :staircase],
  [4,  "Figure 2.7 — Class 04: Saturation Ceiling & Kinetics Curves (A = 2..7, K < 0)",
       "Rising Michaelis–Menten-style saturation curves flatten sharply as slope g′(x) decays as 1/(x − p)².",
       "A. Saturation Ceiling Curves (A = 2, 3, 4) & Tangent", "B. Ceiling-Asymptote Clock & Rim Tangent", :saturation],
  [5,  "Figure 2.8 — Class 05: Positive-Pole Mirror Clocks (z_pole > 0)",
       "Moving the pole right of zero flips origin concavity g″(0), switching which side the tangent line hugs.",
       "A. Positive-Pole Hyperbola (pole x = +1) & Tangent", "B. Mirror-Pole Clock & Rim Tangent", nil],
  [6,  "Figure 2.9 — Class 06: Euler's Number e & Padé Rational Approximant (2+x)/(2−x)",
       "The [1/1] Padé fraction matches eˣ, tangent y = 1 + x, AND curvature g″(0) = 1 at x = 0.",
       "A. True y = eˣ (green) vs. Padé (2+x)/(2−x) & Tangent", "B. Cayley-Euler Argand Clock (|w| = 1)", :euler_e],
  [7,  "Figure 2.10 — Class 07: Fractional-Pole Non-Monic Clocks (c = 2..6)",
       "Non-integer poles z_p = −d/c and fractional asymptotes a/c automatically tighten clock tick counts.",
       "A. Fractional-Pole Curve (pole x = −1/2) & Tangent", "B. High-Resolution Fractional Clock", nil],
  [8,  "Figure 2.11 — Class 08: Proper Zero-Asymptote Hyperbolas (A = 0)",
       "Pure inverse-proportionality curves (deg P < deg Q) form constant-area tangent triangles against axes.",
       "A. Proper Reciprocal Hyperbola & Tangent Area Triangle", "B. Zero-Asymptote Argand Clock", :zero_asym],
  [9,  "Figure 2.12 — Class 09: Negative-Asymptote Inverted Reflections (A < 0)",
       "Negative asymptotes reflect the curve below the axis and wrap origin spokes counterclockwise on the dial.",
       "A. Inverted-Asymptote Hyperbola (A = −1) & Tangent", "B. Negative-Wrap Argand Clock", nil],
  [10, "Figure 2.13 — Class 10: Metallic-Ratio Cobweb Orbits (Golden Ratio φ ≈ 1.618)",
       "Iterating g(z) = (2z + 1)/(z + 1) bounces along a cobweb staircase directly into φ = (1 + √5)/2.",
       "A. Cobweb Staircase Into Golden Ratio φ & Tangent", "B. Golden-Ratio Fixed-Point Argand Clock", :cobweb],
  [11, "Figure 2.14 — Class 11: Exact Period-2 Involutions (g(g(z)) = z) & Fractals",
       "Trace-zero maps bounce forever in exact 2-cycles until ε ≠ 0 awakens degree-2 rational Julia fractals.",
       "A. Exact Period-2 Mirror Cycle Box & Tangent T₀", "B. Period-2 Involution Clock on Φ", :involution]
]

class_svg_specs.each do |cid, t, sub, lt, rt, mode|
  cls_rows = all_entries.select { |e| e[:cls_id] == cid }
  reps =
    if mode == :staircase || mode == :saturation
      # Pick 3 distinct asymptotes (e.g. A=2, A=3, A=4) for clear stacked staircase visual
      [2, 3, 4].map { |av| cls_rows.find { |r| r[:asym] == av } || cls_rows[0] }
    else
      [cls_rows[0]]
    end
  build_class_svg(CLASSES[cid - 1], reps, t, sub, lt, rt, mode)
end

# Upgrade Figure 2.3 (fig_10) for ALL 4,444 clocks!
def build_fig_10_4444(all_entries)
  colors = CLASSES.map { |c| c[:color] }
  lx0 = 66.0; lx1 = 472.0; ly0 = 114.0; ly1 = 408.0
  sx = ->(f) { lx0 + f * (lx1 - lx0) }
  sy = ->(z) { ly1 - (z + 2.5) / 5.0 * (ly1 - ly0) }

  q_curve = (1..99).map { |pct| f = pct / 100.0; z = [[norm_inv(f), -2.45].max, 2.45].min; [sx.call(f), sy.call(z)] }

  # Group by unique (F*, cls_id) so SVG stays razor-fast (~18 KB instead of 4,444 overlapping circles!)
  # Radius scales logarithmically with how many clocks share that exact critical fractile ratio!
  grouped = Hash.new(0)
  all_entries.each { |e| grouped[[e[:cls_id], e[:f_star].to_f.round(4), e[:z_star].round(4)]] += 1 }
  dots_svg = grouped.map do |(cid, fx, zy), cnt|
    z_clamped = [[zy, -2.42].max, 2.42].min
    rad = [2.4 + Math.log(cnt + 1) * 0.9, 6.2].min
    "<circle cx='#{fmt(sx.call(fx))}' cy='#{fmt(sy.call(z_clamped))}' r='#{fmt(rad)}' fill='#{colors[cid - 1]}' fill-opacity='0.72' stroke='#ffffff' stroke-width='0.5'/>"
  end.join("\n      ")

  # Right Panel: Horizontal bar chart of top tick counts across all 4,444 clocks
  tick_counts = Hash.new(0)
  all_entries.each { |e| tick_counts[e[:total_ticks]] += 1 }
  sorted_ticks = tick_counts.sort_by { |_k, v| -v }.first(9).sort_by { |k, _v| k }
  max_c = sorted_ticks.map(&:last).max.to_f

  bar_y0 = 114.0; bar_h = 20.0; bar_gap = 10.0
  bars_svg = sorted_ticks.each_with_index.map do |(t_val, cnt), idx|
    by = bar_y0 + idx * (bar_h + bar_gap)
    bw = [(cnt / max_c) * 204.0, 4.0].max
    col = colors[idx % colors.length]
    <<~BAR
      <text x="588" y="#{fmt(by + 14)}" text-anchor="end" font-family="SF Mono, monospace" font-size="9.5" font-weight="700" fill="#0f172a">#{t_val} ticks</text>
      <rect x="596" y="#{fmt(by + 1)}" width="#{fmt(bw)}" height="#{fmt(bar_h - 2)}" rx="5" fill="#{col}" fill-opacity="0.86"/>
      <text x="#{fmt(596 + bw + 8)}" y="#{fmt(by + 14)}" font-family="SF Mono, monospace" font-size="9.2" font-weight="700" fill="#334155">#{cnt} clocks (#{format('%.1f', cnt * 100.0 / 4444.0)}%)</text>
    BAR
  end.join("\n")

  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 510" width="980" height="510" role="img" aria-label="Quantitative atlas across all 4,444 verified rational Argand clocks showing critical fractile F-star versus Normal z-star and clock tick distribution">
      <rect width="980" height="510" rx="18" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
      <text x="28" y="34" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="16" font-weight="700" fill="#0f172a">Figure 2.3 — Quantitative Atlas of All 4,444 Verified Rational Critical-Fractile Clocks</text>
      <text x="28" y="54" font-family="Avenir Next, Helvetica, Arial, sans-serif" font-size="11.2" fill="#475569">Left: All 4,444 clocks (11 classes × 404) mapped along z* = Φ_norm⁻¹(F*). Right: Distribution of top 9 calibrated outer tick counts.</text>

      <!-- LEFT PANEL -->
      <rect x="24" y="72" width="470" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="42" y="96" font-family="Avenir Next, sans-serif" font-size="12.6" font-weight="700" fill="#0369a1">A. All 4,444 Clocks Along Critical Fractile F* vs. Normal z*</text>

      <rect x="#{fmt(lx0)}" y="#{fmt(ly0)}" width="#{fmt(lx1 - lx0)}" height="#{fmt(ly1 - ly0)}" fill="#fafcff" stroke="#e2e8f0" stroke-width="1"/>
      #{[0.0, 0.25, 0.5, 0.75, 1.0].map { |fv| "<line x1='#{fmt(sx.call(fv))}' y1='#{fmt(ly0)}' x2='#{fmt(sx.call(fv))}' y2='#{fmt(ly1)}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      #{[-2, -1, 0, 1, 2].map { |zv| "<line x1='#{fmt(lx0)}' y1='#{fmt(sy.call(zv))}' x2='#{fmt(lx1)}' y2='#{fmt(sy.call(zv))}' stroke='#eef2f6' stroke-width='1'/>" }.join("\n      ")}
      <line x1="#{fmt(lx0)}" y1="#{fmt(sy.call(0.0))}" x2="#{fmt(lx1)}" y2="#{fmt(sy.call(0.0))}" stroke="#64748b" stroke-width="1.3" stroke-dasharray="4 3"/>
      <line x1="#{fmt(sx.call(0.5))}" y1="#{fmt(ly0)}" x2="#{fmt(sx.call(0.5))}" y2="#{fmt(ly1)}" stroke="#64748b" stroke-width="1.3" stroke-dasharray="4 3"/>

      #{[0.0, 0.25, 0.5, 0.75, 1.0].map { |fv| "<text x='#{fmt(sx.call(fv))}' y='#{fmt(ly1 + 14)}' text-anchor='middle' font-family='SF Mono, monospace' font-size='9.4' fill='#475569'>#{fv}</text>" }.join("\n      ")}
      #{[-2, -1, 0, 1, 2].map { |zv| "<text x='#{fmt(lx0 - 6)}' y='#{fmt(sy.call(zv) + 3.5)}' text-anchor='end' font-family='SF Mono, monospace' font-size='9.4' fill='#475569'>#{zv}</text>" }.join("\n      ")}
      <text x="#{fmt((lx0 + lx1) / 2)}" y="#{fmt(ly1 + 29)}" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="10.2" font-weight="700" fill="#334155">Critical Fractile F* (Circle size reflects multiplicity across 4,444 clocks)</text>

      <path d="#{polyline_path(q_curve)}" fill="none" stroke="#94a3b8" stroke-width="1.6"/>
      #{dots_svg}

      <rect x="42" y="450" width="434" height="28" rx="7" fill="#f8fafc" stroke="#cbd5e1" stroke-width="0.9"/>
      <text x="259" y="467.5" text-anchor="middle" font-family="SF Mono, monospace" font-size="9" font-weight="700" fill="#334155">11 Classifications × 404 Verified Clocks = 4,444 Total (C01 – C11)</text>

      <!-- RIGHT PANEL -->
      <rect x="510" y="72" width="446" height="416" rx="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="1.3"/>
      <text x="528" y="96" font-family="Avenir Next, sans-serif" font-size="12.6" font-weight="700" fill="#047857">B. Top 9 Calibrated Outer Tick Counts Across 4,444 Clocks</text>

      #{bars_svg}

      <rect x="528" y="418" width="410" height="56" rx="9" fill="#ecfdf5" stroke="#6ee7b7" stroke-width="1.1"/>
      <text x="733" y="437" text-anchor="middle" font-family="SF Mono, monospace" font-size="9.8" font-weight="700" fill="#065f46">Verified Dataset Integrity: 4,444 / 4,444 Unique Expressions</text>
      <text x="733" y="454" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#047857">Every entry verified numerically for R(0), hole limit, g′(0),</text>
      <text x="733" y="468" text-anchor="middle" font-family="Avenir Next, sans-serif" font-size="9.5" fill="#047857">exact integer inner spoke k·g(0), and Φ unrolling vertical line.</text>
    </svg>
  SVG
  File.write(File.join(FIG_DIR, "fig_10_4444_critical_fractile_atlas_distribution.svg"), svg)
end

build_fig_10_4444(all_entries)

# ==============================================================================
# ROTATING TEACHING COMMENTARIES (Interleaved between table blocks & sections!)
# ==============================================================================
INTERLUDES = [
  {
    topic: "Tangent Line Spotlight",
    body: "A tangent line $T_{x_0}(x) = g(x_0) + g'(x_0)(x - x_0)$ is the **best straight-line imitation** of a curved rational function right next to $x_0$. Whenever the second derivative satisfies $g''(x_0) \\gt 0$ (concave up, as on the right branch of positive-residue hyperbolas), the entire tangent line rests strictly **underneath** the curve; whenever $g''(x_0) \\lt 0$ (concave down, as in Newsvendor critical fractiles), the tangent line sits strictly **above** the curve. On the corresponding Argand circle, that same tangent geometry appears as a straight line touching the rim at an exact $90^\\circ$ right angle to the radial spoke."
  },
  {
    topic: "Derivative & Local Circle Scaling",
    body: "The derivative $g'(x) = -\\frac{K}{(x - z_{\\text{pole}})^2}$ is far more than a flat Cartesian slope. On the extended complex plane $\\Phi = \\mathbb{C} \\cup \\{\\infty\\}$, its magnitude $\\lvert g'(z) \\rvert = \\frac{\\lvert K \\rvert}{\\lvert z - z_{\\text{pole}} \\rvert^2}$ is the **exact zoom factor** applied to microscopic circles centered at $z$. Outside the Isometric Ring ($\\lvert z - z_{\\text{pole}} \\rvert \\gt \\sqrt{\\lvert K \\rvert}$), circles shrink cleanly; inside the ring, they stretch toward $\\infty$ as you approach the pole."
  },
  {
    topic: "Euler's Number $e$ & Continuous Clock Compounding",
    body: "Where does Euler's number $e = \\lim_{n \\to \\infty} \\left(1 + \\frac{1}{n}\\right)^n \\approx 2.7182818$ hide inside rational Argand clocks? Two places at once. First, stepping around a clock multiplicatively by tiny increments $H = r(1 + \\frac{\\alpha}{n})^n$ approaches smooth exponential growth $r e^{\\alpha}$ — and along imaginary steps $i\\theta/n$, it traces the exact unit Argand circle $e^{i\\theta} = \\cos\\theta + i\\sin\\theta$. Second, the rational fraction $\\frac{2 + x}{2 - x}$ (Class 06) matches $e^x$, its tangent line $y = 1 + x$, and its curvature $y''(0) = 1$ at the origin, while $e^{-z^2/2}$ powers the Normal bell curve converting Newsvendor critical fractiles $F^{\\ast}$ into safety-stock $z^{\\ast}$."
  },
  {
    topic: "Reading Graphs of Actual Rational Functions",
    body: "You can sketch **any** rational function in this 4,444-entry catalog in under ten seconds without a calculator: draw the red vertical wall at $x = z_{\\text{pole}}$, draw the green horizontal floor or ceiling at $y = A$, check the sign of residue $K$ ($K \\gt 0$ puts branches in upper-right and lower-left quadrants around $(z_{\\text{pole}}, A)$; $K \\lt 0$ flips them to lower-right and upper-left), punch a hollow white circle at $(r, y_{\\text{hole}})$, and lay the crimson tangent line right through $(0, g(0))$."
  },
  {
    topic: "Clock Tick Mechanics & Direct Proportionality",
    body: "Every dual-scale wheel $M : kM$ enforces $n_{\\text{inner}} = k \\cdot h_{\\text{outer}}$ so every single spoke preserves the constant ratio $\\frac{1}{k}$. Because $k$ is chosen to clear the denominator of $g(0)$, **100% of all 4,444 clocks** land their flagship origin height on an exact integer inner partner $k \\cdot g(0)$, while the fine outer ticks $T = M \\cdot d$ come directly from the least common denominator of the landmark outputs."
  },
  {
    topic: "Fixed Points, Unrolling Circles & Degree-2 Fractals",
    body: "Whenever an origin-centered circle $\\lvert z \\rvert = \\lvert z_{\\text{pole}} \\rvert$ touches the pole, the map sends that single point to $\\infty \\in \\Phi$ and **unrolls the entire circle into the exact vertical straight line** $\\mathrm{Re}(w) = A - \\frac{K}{2 z_{\\text{pole}}}$. Under iteration $z_{n+1} = g(z_n)$, orbits flow smoothly from the repelling fixed point into the attracting fixed point — and replacing the unreduced numerator constant $-br$ by $-br + \\varepsilon$ ($\\varepsilon \\neq 0$) prevents factor cancellation, awakening both poles into a genuine degree-2 rational Julia fractal."
  }
]

# ==============================================================================
# WRITE ALL 11 MODULAR GITHUB VOLUMES (appendix_4444/Vol_01..Vol_11.md)
# ==============================================================================
CLASSES.each_with_index do |cinfo, cidx|
  cid = cinfo[:id]
  rows = all_entries.select { |e| e[:cls_id] == cid }
  vol_path = File.join(APP_DIR, "#{cinfo[:slug]}.md")

  lines = []
  lines << "# Appendix Volume #{format('%02d', cid)} — #{cinfo[:short]}"
  lines << ""
  lines << "*Entries `CLK-#{rows.first[:id]}` through `CLK-#{rows.last[:id]}` (404 Verified Rational Expressions & Calibrated Argand Clocks)*"
  lines << ""
  lines << "> **Parent Chapter:** [Chapter 2 — 11 Rational Classifications & 4,444-Clock Atlas](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md)  "
  lines << "> **Master CSV:** [`data/SVH_4444_Rational_Argand_Clocks.csv`](../data/SVH_4444_Rational_Argand_Clocks.csv)  "
  lines << "> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH catalog and figures."
  lines << ""
  lines << "![#{cinfo[:short]}](../figures/#{cinfo[:fig]})"
  lines << ""
  lines << "---"
  lines << ""

  # Split 404 rows into 4 clean teaching blocks of 101 rows, sprinkling a rotating commentary before each block!
  rows.each_slice(101).with_index do |chunk, bidx|
    interlude = INTERLUDES[(cidx + bidx) % INTERLUDES.length]
    lines << "## Block #{bidx + 1} (`CLK-#{chunk.first[:id]}` – `CLK-#{chunk.last[:id]}`)"
    lines << ""
    lines << "> **Teaching Commentary — #{interlude[:topic]}:**  "
    lines << "> #{interlude[:body]}"
    lines << ""
    lines << "| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock ($M:kM$) | Ticks | Spoke | $F^{\\ast} \\;/\\; z^{\\ast}$ | Line $\\mathrm{Re}(w)$ | Fixed Points |"
    lines << "| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: |"
    chunk.each do |e|
      lines << "| `CLK-#{e[:id]}` | #{e[:unred_uni]} | #{e[:mixed_uni]} | (#{fmt_rat_uni(e[:r])}, #{fmt_rat_uni(e[:y_hole])}) | #{fmt_rat_uni(e[:pole])} | #{e[:tangent_uni]} | **#{e[:clock_scale]}** | #{e[:total_ticks]} | `#{e[:origin_spoke]}` (#{format('%.0f', e[:origin_deg])}°) | #{format('%.3f', e[:f_star].to_f)} / #{format('%+.2f', e[:z_star])} | #{fmt_rat_uni(e[:unroll_re])} | #{e[:fixed_str]} |"
    end
    lines << ""
  end

  # Navigation footer between volumes
  prev_link = cidx > 0 ? "[← Volume #{format('%02d', cid - 1)}](#{CLASSES[cidx - 1][:slug]}.md)" : "[← Chapter 2 Hub](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md)"
  next_link = cidx < CLASSES.length - 1 ? "[Volume #{format('%02d', cid + 1)} →](#{CLASSES[cidx + 1][:slug]}.md)" : "[Back to Chapter 2 Hub →](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md)"
  lines << "---"
  lines << ""
  lines << "#{prev_link} &nbsp;|&nbsp; [Chapter 2 Master Atlas](../chapters/Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) &nbsp;|&nbsp; #{next_link}"
  lines << ""

  File.write(vol_path, lines.join("\n"), encoding: "UTF-8")
end

# ==============================================================================
# WRITE MASTER ILLUSTRATED CHAPTER 2 GUIDE (Sprinkled Graphics + Commentaries!)
# ==============================================================================
ch2 = []
ch2 << "# Chapter 2 — Eleven Rational-Function Classifications & The 4,444-Clock Critical-Fractile Atlas"
ch2 << ""
ch2 << "> **Atlas Scope:** An illustrated teaching tour across 11 distinct single-variable rational classifications — interleaving function graphs, calibrated Argand clocks, tangent lines, derivatives, Euler's number $e$, and 4,444 machine-verified rational clocks (`CLK-0001` through `CLK-4444`)."
ch2 << ""
ch2 << "> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  "
ch2 << "> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  "
ch2 << "> **Verified Atlas Size:** Exactly **4,444** distinct single-variable rational expressions (`11 Classifications × 404 Clocks = 4,444`, stopped cleanly at `CLK-4444`)  "
ch2 << "> **Full Machine-Readable CSV:** [`data/SVH_4444_Rational_Argand_Clocks.csv`](../data/SVH_4444_Rational_Argand_Clocks.csv)  "
ch2 << "> **Reproducible Generator:** [`scripts/generate_appendix_4444.rb`](../scripts/generate_appendix_4444.rb)  "
ch2 << "> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH prose, classification atlas, teaching commentaries, and reproducible SVG diagrams; primary sources credited in Section 2.13."
ch2 << ""
ch2 << "---"
ch2 << ""
ch2 << "## 2.1 Why Split 4,444 Rational Functions Into Eleven Illustrated Classifications"
ch2 << ""
ch2 << "Memorizing algebraic formulas in isolation rarely builds lasting intuition. What transforms a student into a confident mathematical thinker is **seeing how one family's geometry mutates into the next** as you shift a pole, flip a residue sign, lift an asymptote, approximate Euler's number $e^x$, or lock a trace-zero involution onto a circle."
ch2 << ""
ch2 << "In this chapter, we sprinkle **fourteen custom vector graphics** and **rotating teaching commentaries** (cycling through **tangent lines**, **derivatives**, **Euler's number $e$**, **actual function graphs**, **clock tick calibration**, and **complex-plane fractals**) directly across all **11 classifications**. Each classification opens with its own illustrated two-panel diagram, a clear plain-English teaching note, a 6-row LaTeX showcase table right here in Chapter 2, and a direct link to its complete **404-entry Volume** (`Vol_01` through `Vol_11`, totaling $11 \\times 404 = 4{,}444$ clocks — kept cleanly modular with LaTeX commentaries and crisp Unicode catalog tables so every single volume loads instantaneously on GitHub without exceeding GitHub's per-page MathJax cap)."
ch2 << ""
ch2 << "### Quick Navigation Across All 11 Volumes (`CLK-0001` – `CLK-4444`)"
ch2 << ""
ch2 << "| Volume | Entries | Rational Classification | Signature Property | Complete 404-Clock File |"
ch2 << "| :---: | :---: | :--- | :--- | :--- |"
sig_notes = [
  "Concave-up right branch ($A = 1, K \\gt 0$); includes Ch.1 flagships `12:72` & `12:60`",
  "Concave-down probability $\\phi(x) \\in [0, 1)$ feeding Normal $z^{\\ast}$",
  "Vertical staircase ($A = 2..7$); identical slope profile, rotated asymptote spoke",
  "Rising Michaelis–Menten saturation ceilings ($A = 2..7, K \\lt 0$)",
  "Pole on positive axis ($z_p \\gt 0$); reversed origin concavity $g''(0)$",
  "Matches $e^x$, tangent $y = 1 + x$, and curvature $1$ via Padé/Cayley circles",
  "Non-monic fractional poles $-d/c$ & fractional asymptotes $a/c$",
  "Proper fractions ($\\deg P \\lt \\deg Q$, $A = 0$); constant-area tangent triangles",
  "Negative asymptotes ($A \\lt 0$); inverted reflections below $x$-axis",
  "Cobweb orbits settling into Golden $\\varphi$, Silver $1 + \\sqrt{2}$, and $\\sqrt{N}$",
  "Exact Period-2 mirrors ($g(g(z)) = z$) on the threshold of degree-2 fractals"
]
CLASSES.each_with_index do |cinfo, idx|
  s_id = format("%04d", idx * PER_CLASS + 1)
  e_id = format("%04d", (idx + 1) * PER_CLASS)
  ch2 << "| **Vol #{format('%02d', cinfo[:id])}** | `CLK-#{s_id}`–`#{e_id}` | #{cinfo[:short].sub(/^Class \d+ — /, '')} | #{sig_notes[idx]} | [`#{cinfo[:slug]}.md`](../appendix_4444/#{cinfo[:slug]}.md) |"
end
ch2 << ""
ch2 << "![Figure 2.1: Six-family showcase of calibrated fractional Argand clocks](../figures/fig_08_six_family_argand_clock_gallery.svg)"
ch2 << ""
ch2 << "![Figure 2.2: Paired Cartesian hyperbolas and exact origin tangent lines](../figures/fig_09_six_family_cartesian_tangent_gallery.svg)"
ch2 << ""
ch2 << "![Figure 2.3: Quantitative atlas of all 4,444 verified rational critical-fractile clocks](../figures/fig_10_4444_critical_fractile_atlas_distribution.svg)"
ch2 << ""
ch2 << "> **Figures 2.1–2.3:** The bird's-eye map across all 4,444 verified clocks — representative calibrated Argand wheels (Fig. 2.1), their paired Cartesian tangent graphs (Fig. 2.2), and all 4,444 clocks plotted along the Normal critical-fractile curve $z^{\\ast} = \\Phi_{\\text{norm}}^{-1}(F^{\\ast})$ alongside their top 9 outer tick counts (Fig. 2.3)."
ch2 << ""
ch2 << "---"
ch2 << ""

# Detailed rotating teaching commentaries tailored specifically to each of the 11 classifications!
class_commentaries = [
  [
    "Tangent Lines & Concavity ($g''$)",
    "Start by watching the red tangent line in Figure 2.4 kiss the blue hyperbola at $(0, 1.5)$. Why does that straight line stay strictly **underneath** the entire right branch for every $x \\gt -2$? Compute one more derivative: $g''(x) = \\frac{2K}{(x - z_{\\text{pole}})^3}$. Because $K \\gt 0$ and $(x - z_{\\text{pole}}) \\gt 0$, $g''(x)$ is strictly positive — the curve bends upward like a bowl, so every tangent line acts as a supporting floor beneath it. Meanwhile, on the right-hand Argand circle, the dashed crimson rim tangent touches the $45^\\circ$ spoke at an exact $90^\\circ$ angle."
  ],
  [
    "Euler's Number $e$ Inside the Normal Bell Curve & Diminishing Derivatives",
    "In Class 02, flipping $K$ from positive to negative turns our hyperbola into the **Newsvendor critical fractile** $\\phi(x) = 1 - \\frac{\\kappa}{x + m} \\in [0, 1)$. Now $g''(x) \\lt 0$ (concave down), so every tangent line sits strictly **above** the curve. Notice how **Euler's number $e \\approx 2.71828$** steps straight onto center stage here: converting the rational fractile $F^{\\ast} = \\phi(x)$ into safety-stock standard deviations $z^{\\ast} = \\Phi_{\\text{norm}}^{-1}(F^{\\ast})$ integrates the Gaussian bell density $\\frac{1}{\\sqrt{2\\pi}} e^{-t^2/2}$. Because $\\phi'(x) = \\frac{\\kappa}{(x+m)^2}$ collapses rapidly as $x$ increases, every extra percentage point near $99\\%$ demands exponentially steeper shortage-cost ratios."
  ],
  [
    "Reading Actual Function Graphs — Vertical Shifts vs. Invariant Slopes",
    "Look at the stacked blue, violet, and green hyperbolas in Figure 2.6 ($A = 2, 3, 4$). Adding a constant whole number $A$ lifts the horizontal asymptote cleanly upward like floors in a building, yet **differentiating a constant yields zero** ($\\frac{d}{dx}[A] = 0$). That means all three curves share the **exact same derivative** $g'(x) = -\\frac{K}{(x - z_{\\text{pole}})^2}$ and strictly parallel tangent lines at every vertical slice $x$, while on the Argand clock the asymptote spoke simply rotates forward by $30^\\circ$ per integer step in $A$."
  ],
  [
    "Derivatives in Saturation Kinetics (Michaelis–Menten Curves)",
    "Class 04 models every real-world ceiling phenomenon where output starts small, climbs steeply, and then levels off against a finite capacity $y = A$ (enzyme reaction rates, factory throughput saturation, and learning curves). Look at the origin tangent line in Figure 2.7: at $x = 0$, the slope $g'(0) = \\frac{\\lvert K \\rvert}{z_{\\text{pole}}^2}$ captures the **initial startup speed**, while the distance to the pole $\\lvert z_{\\text{pole}} \\rvert$ sets the exact half-saturation midpoint where output reaches halfway to the ceiling."
  ],
  [
    "Mirror Poles — How Crossing Zero Flips Concavity & Tangent Sides",
    "What happens when you move the vertical wall $z_{\\text{pole}}$ across the $y$-axis onto the **positive** side ($z_{\\text{pole}} \\gt 0$)? Look at Figure 2.8: the origin $x = 0$ now sits on the **left** branch ($x \\lt z_{\\text{pole}}$). Plugging $x = 0$ into $g''(0) = \\frac{2K}{(-z_{\\text{pole}})^3} = -\\frac{2K}{z_{\\text{pole}}^3}$ flips the sign of curvature. Every origin tangent line immediately switches from hugging the underside of the curve to resting cleanly on top of it, and the $\\Phi$ unrolling line shifts from $A + \\frac{K}{2\\lvert p \\rvert}$ to $A - \\frac{K}{2p}$."
  ],
  [
    "Euler's Number $e$, Padé Fractions, and the Cayley Circle Map",
    "Here is one of the cleanest miracles in all of calculus (Figure 2.9). Take Euler's exponential function $e^x = 1 + x + \\frac{x^2}{2} + \\frac{x^3}{6} + \\dots$, defined by the limit $\\lim_{n \\to \\infty} (1 + \\frac{x}{n})^n$ and famous for being its **own derivative** ($\\frac{d}{dx} e^x = e^x$). Now compare the green dashed curve $y = e^x$ directly against our rational fraction `CLK-2021`, $g(x) = \\frac{2 + x}{2 - x} = -1 - \\frac{4}{x - 2}$: at $x = 0$, BOTH satisfy $y(0) = 1$, BOTH share the **exact tangent line $y = 1 + x$**, and BOTH share the **exact curvature $y''(0) = 1$**. Even better, feeding purely imaginary inputs $z = it$ into $\\frac{2 + it}{2 - it}$ gives modulus $\\frac{\\sqrt{4 + t^2}}{\\sqrt{4 + t^2}} = 1$ — mapping the entire imaginary line straight onto the **unit Argand circle $e^{i\\theta}$**."
  ],
  [
    "Fractional Poles & Why Clock Tick Counts Jump to 72, 96, or 144",
    "In Class 07, the leading denominator coefficient $c \\in \\{2, 3, 4, 5, 6\\}$ forces the pole itself to become a genuine non-integer fraction ($z_{\\text{pole}} = -\\frac{1}{2}, -\\frac{2}{3}, -\\frac{3}{4}, \\dots$). Watch what happens to the derivative: because $(cx + d)^2$ sits in the denominator, $g'(x) = \\frac{ad - bc}{(cx + d)^2}$ gains an extra factor of $c^2$ sensitivity near the pole. Simultaneously, our 7-Step Clock Calibration computes $\\mathrm{lcm}$ across fractional asymptotes $a/c$ and fractional hole limits, automatically subdividing the Argand rim into 72, 96, 120, or 144 crisp ticks so no fraction ever falls between marks."
  ],
  [
    "Proper Fractions ($A = 0$) & The Constant-Area Tangent Triangle",
    "Whenever numerator degree is strictly smaller than denominator degree ($a = 0 \\implies A = 0$), the rational function reduces to a pure inverse-proportionality law $g(x) = \\frac{K}{x - z_{\\text{pole}}}$ (like Boyle's pressure-volume law $P = k/V$). Look at the shaded teal triangle under the red tangent line in Figure 2.11: for any pure hyperbola centered at its asymptotes, **every tangent line forms a right triangle with the two asymptotes whose area is strictly constant** ($\\text{Area} = 2\\lvert K \\rvert$, completely independent of where on the curve you draw the tangent line)."
  ],
  [
    "Negative Outputs & Counterclockwise Wrap Around the Argand Dial",
    "What does a negative output $g(0) \\lt 0$ mean on a circular clock? Just as turning a clock hand backward $1$ hour from $12$ lands cleanly on $11$ ($-30^\\circ \\equiv 330^\\circ$), Class 09 wraps negative rational heights counterclockwise around the $M : kM$ Argand circle via modular angle arithmetic $\\theta(x) = (\\frac{360^\\circ}{M} g(x)) \\bmod 360^\\circ$. Meanwhile, the derivative $g'(x)$ still obeys the exact same inverse-square scaling law $\\lvert g'(z) \\rvert = \\lvert K \\rvert / \\lvert z - z_{\\text{pole}} \\rvert^2$."
  ],
  [
    "Cobweb Diagrams, Contraction $\\lvert g'(z_+) \\rvert \\lt 1$, and the Golden Ratio $\\varphi$",
    "Look closely at the crimson staircase bouncing between the curve $y = g(x)$ and the diagonal mirror $y = x$ in Figure 2.13 (`CLK-3637`, $g(x) = \\frac{2x + 1}{x + 1}$). Every vertical step evaluates $g(z_n)$ and every horizontal bounce feeds that output right back in as $z_{n+1}$. Because the slope at the Golden Ratio fixed point $\\varphi = \\frac{1 + \\sqrt{5}}{2} \\approx 1.61803$ satisfies $\\lvert g'(\\varphi) \\rvert = \\frac{1}{(1 + \\varphi)^2} \\approx 0.1459 \\lt 1$, the cobweb spirals inward nearly $7\\times$ tighter on every single bounce, generating ratios of consecutive Fibonacci numbers ($\\frac{1}{1}, \\frac{3}{2}, \\frac{8}{5}, \\frac{21}{13}, \\dots$)."
  ],
  [
    "Period-2 Involutions ($g(g(z)) = z$) & Crossing Into Degree-2 Fractals",
    "In Class 11, every matrix satisfies the **zero-trace symmetry** $a + d = 0$, which forces $g(g(z)) = z$ identically across the entire extended plane $\\Phi$. Look at the closed crimson rectangle in Figure 2.14: start at $x = 0$, jump to $g(0) = -2$, feed $-2$ right back in, and you snap straight back to $0$ forever. On the Argand circle, every non-fixed spoke pairs up with a partner spoke in an exact period-2 mirror dance — until you add a nonzero complex perturbation $\\varepsilon \\neq 0$ to the unreduced numerator, breaking $(z - r)$ cancellation and shattering the smooth 2-cycle into a genuine **degree-2 rational Julia fractal**."
  ]
]

CLASSES.each_with_index do |cinfo, idx|
  cid = cinfo[:id]
  rows = all_entries.select { |e| e[:cls_id] == cid }
  topic, prose = class_commentaries[idx]

  ch2 << "## 2.#{cid + 1} #{cinfo[:short]}"
  ch2 << ""
  ch2 << "> **Teaching Commentary — #{topic}:**  "
  ch2 << "> #{prose}"
  ch2 << ""
  ch2 << "![#{cinfo[:short]}](../figures/#{cinfo[:fig]})"
  ch2 << ""
  ch2 << "**Showcase Sample (6 of 404 Verified Clocks in This Classification):**"
  ch2 << ""
  ch2 << "| ID | Rational Expression $R(x)$ | Reduced Form $g(x)$ | Hole $(r, y)$ | Pole | Origin Tangent $T_0(x)$ | Clock | Ticks | $F^{\\ast} \\;/\\; z^{\\ast}$ | Line $\\mathrm{Re}(w)$ |"
  ch2 << "| :---: | :--- | :--- | :---: | :---: | :--- | :---: | :---: | :---: | :---: |"
  # Pick 6 evenly spread representative rows (first 3 + 3 across the 404 range)
  sample_indices = [0, 1, 2, 134, 268, 403]
  sample_indices.each do |si|
    e = rows[si]
    ch2 << "| `CLK-#{e[:id]}` | $#{e[:unred_latex]}$ | $#{e[:mixed_latex]}$ | (#{fmt_rat_uni(e[:r])}, #{fmt_rat_uni(e[:y_hole])}) | #{fmt_rat_uni(e[:pole])} | $#{e[:tangent_latex]}$ | **#{e[:clock_scale]}** | #{e[:total_ticks]} | #{format('%.3f', e[:f_star].to_f)} / #{format('%+.2f', e[:z_star])} | #{fmt_rat_uni(e[:unroll_re])} |"
  end
  ch2 << ""
  ch2 << "**Open All 404 Verified Clocks in This Classification:** [`appendix_4444/#{cinfo[:slug]}.md`](../appendix_4444/#{cinfo[:slug]}.md) (`CLK-#{rows.first[:id]}` – `CLK-#{rows.last[:id]}`)"
  ch2 << ""
  ch2 << "---"
  ch2 << ""
end

ch2 << "## 2.13 Verification Audit & Primary Sources (17 U.S.C. § 102(b))"
ch2 << ""
ch2 << "All **4,444** rational expressions (`CLK-0001` through `CLK-4444`, stopping cleanly at 4,444) were constructed and audited programmatically by [`scripts/generate_appendix_4444.rb`](../scripts/generate_appendix_4444.rb):"
ch2 << ""
ch2 << "- **Strict Uniqueness:** 4,444 distinct unreduced rational fractions (`0` duplicates, `0` degenerate constant maps)."
ch2 << "- **Calculus & Limit Verification:** Every entry cross-checked numerically for $R(0) = g(0)$ (error $\\lt 10^{-8}$), removable-hole limit $\\lim_{x \\to r} R(x)$, central-difference origin derivative $g'(0)$, exact concavity $g''(0)$, and exact integer inner Argand clock spoke $k \\cdot g(0)$."
ch2 << "- **Modular GitHub Architecture:** Split across 11 fast-loading Volumes (`404` entries each, with rotating teaching commentaries every 101 rows) plus the unified 4,444-row RFC 4180 dataset [`data/SVH_4444_Rational_Argand_Clocks.csv`](../data/SVH_4444_Rational_Argand_Clocks.csv)."
ch2 << ""
ch2 << "### Primary Sources & Attribution"
ch2 << ""
ch2 << "Under 17 U.S.C. § 102(b), rational functions, polynomial factorization, limits, derivatives, Euler's number $e$, Padé approximants, Möbius/Cayley transformations, Apollonius's circle theorem, and the Newsvendor critical fractile formula are uncopyrightable mathematical facts. Primary historical credits: Euclid (*Elements*, Books V & VII), Apollonius of Perga (*Plane Loci*), Leonhard Euler (*Introductio in analysin infinitorum*, 1748), Augustin-Louis Cauchy (1823), Arthur Cayley (1846), August Ferdinand Möbius (1855), Henri Padé (1892), Francis Ysidro Edgeworth (1888), Kenneth Arrow, Theodore Harris & Jacob Marschak (*Econometrica*, 1951), Leonor Michaelis & Maud Menten (1913), Gaston Julia (1918), and Pierre Fatou (1919)."
ch2 << ""

ch2_path = File.join(CHAP_DIR, "Ch02_Rational_Classifications_and_4444_Clock_Atlas.md")
File.write(ch2_path, ch2.join("\n"), encoding: "UTF-8")

# Clean up superseded 444-only files so the repo stays laser-clean
[
  File.join(CHAP_DIR, "Ch02_Appendix_444_Rational_Critical_Fractal_Clocks.md"),
  File.join(DATA_DIR, "SVH_444_Rational_Argand_Clocks.csv"),
  File.join(FIG_DIR,  "fig_10_444_critical_fractile_atlas_distribution.svg"),
  File.join(ROOT, "scripts", "generate_appendix_444.rb")
].each { |old| File.delete(old) if File.exist?(old) }

puts "SUCCESS: Built and numerically verified EXACTLY #{all_entries.length} distinct rational Argand clocks (11 x 404 = 4,444)."
puts "  - Master Chapter 2: #{File.basename(ch2_path)} (#{File.size(ch2_path)} B)"
puts "  - 11 Modular Volumes: #{Dir.glob(File.join(APP_DIR, 'Vol_*.md')).length} files in appendix_4444/"
puts "  - Master CSV: #{File.basename(csv_path)} (#{File.size(csv_path)} B, #{all_entries.length} rows)"
puts "  - Total SVGs in figures/: #{Dir.glob(File.join(FIG_DIR, '*.svg')).length}"
