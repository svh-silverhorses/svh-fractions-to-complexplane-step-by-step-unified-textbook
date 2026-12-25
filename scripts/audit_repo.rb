#!/usr/bin/env ruby
# frozen_string_literal: true
# SVH GitHub Textbook Repository Auditor (GitHub MathJax + REXML + Table Integrity)
# Verifies:
#   1. Zero non-factorial exclamation points in Markdown prose and SVG labels
#   2. Zero forbidden \widehat{\mathbb{C}} notation (must use capital \Phi)
#   3. Zero GitHub-disallowed MathJax macros (\operatorname, \newcommand, \def, etc.)
#   4. Zero stray ASCII control characters (e.g., accidental \f, \b from string escapes)
#   5. Zero raw < or > inside inline/display math (must use \lt / \gt for GFM safety)
#   6. Zero unescaped LaTeX command words missing backslash inside math
#   7. Zero raw ^* inside math (must use ^{\ast} to avoid GFM italics collision)
#   8. Zero indented $$ blocks or missing blank lines before/after $$
#   9. Zero inline $...$ inside *...* italics, [link](url) labels, )$)` pairs, or $-$ dashes
#  10. Every page strictly below GitHub's per-page MathJax quota cap (<= 550 expressions)
#  11. Balanced display math ($$) blocks, balanced braces, and consistent table columns
#  12. Every relative Markdown image path resolves to an existing file on disk
#  13. Strict REXML XML parse validity on every SVG figure
#  14. Required 17 U.S.C. § 102(b) originality & primary sources blocks in chapters
#  15. Zero CommonMark-stripped punctuation escapes (\!, \,, \;, \:, \{, \}) inside math

require "rexml/document"

ROOT = File.expand_path("..", __dir__)
MAX_MATH_PER_PAGE = 550
DISALLOWED_MACROS = /\\(operatorname|newcommand|renewcommand|def|gdef|edef|xdef|let)\b/
SUSPECT_UNESCAPED = /(?<!\\)\b(dots|frac|sqrt|text|mathrm|times|cdot|approx|infty|varphi|theta|alpha|Delta|pm|neq|lvert|rvert|implies|iff|mapsto)\b/

def audit_markdown(path)
  rel = path.sub("#{ROOT}/", "")
  text = File.read(path, encoding: "UTF-8")
  lines = text.lines

  # 1. Non-factorial exclamation points
  cleaned = text.gsub(/!\[[^\]]*\]\([^)]+\)/, "")
                .gsub(/<!--.*?-->/m, "")
                .gsub(/\[!(?:NOTE|TIP|IMPORTANT|WARNING|CAUTION)\]/, "")
                .gsub(/(?:\b[a-zA-Z0-9]+|\))!/, "")
  bangs = cleaned.scan(/!/).length

  # 2. Forbidden notation & disallowed GitHub MathJax macros
  forbidden_chat = text.scan(/\\widehat\{\\mathbb\{C\}\}/).length
  disallowed = text.scan(DISALLOWED_MACROS).length

  # 3. Balanced display math blocks
  display_delims = text.scan(/^\s*\$\$\s*$/).length
  unclosed_display = display_delims.odd?

  # 4. Line-by-line GitHub GFM + MathJax + table integrity checks
  ctrl_chars = 0
  raw_angles = 0
  unescaped_kw = 0
  unbalanced_braces = 0
  tbl_mismatches = 0
  odd_dollars = 0
  caret_stars = 0
  bad_disp_fmt = 0
  italic_math = 0
  link_math = 0
  paren_bug = 0
  dash_bug = 0
  cm_escape_bug = 0
  math_count = 0
  details = []

  in_code = false
  in_disp = false
  expected_cols = nil

  lines.each_with_index do |line, idx|
    ln = idx + 1
    ctrl_chars += 1 if line =~ /[\x00-\x08\x0B\x0C\x0E-\x1F]/
    s = line.strip
    if s.start_with?("```")
      in_code = !in_code
      expected_cols = nil
      next
    end
    next if in_code

    if s == "$$"
      if !in_disp
        math_count += 1
        if line =~ /^\s+\$\$/
          bad_disp_fmt += 1
          details << "L#{ln}: indented opening $$"
        end
        if idx > 0 && !lines[idx - 1].strip.empty?
          bad_disp_fmt += 1
          details << "L#{ln}: missing blank line before $$"
        end
      else
        if line =~ /^\s+\$\$/
          bad_disp_fmt += 1
          details << "L#{ln}: indented closing $$"
        end
        if idx + 1 < lines.length && !lines[idx + 1].strip.empty?
          bad_disp_fmt += 1
          details << "L#{ln}: missing blank line after $$"
        end
      end
      in_disp = !in_disp
      expected_cols = nil
      next
    end

    if !in_disp && s.start_with?("|") && s.end_with?("|")
      cols = s.scan(/(?<!\\)\|/).length - 1
      if expected_cols.nil?
        expected_cols = cols
      elsif cols != expected_cols
        tbl_mismatches += 1
      end
    else
      expected_cols = nil
    end

    chunks =
      if in_disp
        [line]
      else
        bt_found = []
        without_bt = line.gsub(/\$`([^`]+)`\$/) do |m|
          bt_found << Regexp.last_match(1)
          " BTMATH "
        end
        no_code = without_bt.gsub(/`[^`]*`/, "")
        if no_code.scan(/(?<!\\)\$/).length.odd?
          odd_dollars += 1
          details << "L#{ln}: odd number of $"
        end
        if no_code =~ /\$[^\$]+\)\$\)/
          paren_bug += 1
          details << "L#{ln}: )$)` collision"
        end
        if no_code =~ /\$[^\$]+\$[\u2013\u2014-]\$/
          dash_bug += 1
          details << "L#{ln}: $-$ dash collision"
        end
        if no_code =~ /[A-Za-z0-9]-[\$][^\$]+\$/
          dash_bug += 1
          details << "L#{ln}: word-$...$ hyphen-before-dollar collision"
        end
        if no_code =~ /\[[^\]\|]*\$[^\]\|]*\]\([^)]+\)/
          link_math += 1
          details << "L#{ln}: $ inside Markdown link text"
        end
        no_bold = no_code.gsub(/\*\*[^*\n]+\*\*/, "")
        if no_bold =~ /(?<!\*)\*[^*\n]*\$[^*\n]*\*(?!\*)/
          italic_math += 1
          details << "L#{ln}: $ inside *...* italics"
        end
        # CommonMark underscore emphasis stealing across/inside plain $...$ (left-flanking }_ or )_ paired with right-flanking _{)
        if no_code =~ /[\}\)\]\(,]_[^\s].*?[^\s]_[\{\}\)\]\(,\\]/ && no_code =~ /(?<!\\)\$/
          italic_math += 1
          details << "L#{ln}: CommonMark _ emphasis trap in inline math (wrap with $`...`$)"
        end
        plain_found = no_code.scan(/\$([^\$]+)\$/).flatten
        found = bt_found + plain_found
        math_count += found.length
        found
      end

    chunks.each do |m|
      if m =~ /[<>]/
        raw_angles += 1
        details << "L#{ln}: raw < or > inside math"
      end
      if m.include?("^*")
        caret_stars += 1
        details << "L#{ln}: raw ^* inside math (use ^{\\ast})"
      end
      if m.match?(/\\[!,;:%\{\}]/) || m.include?("\\\\[")
        cm_escape_bug += 1
        details << "L#{ln}: CommonMark-stripped escape (\\!, \\,, \\;, \\:, \\%, \\{, \\}, \\\\[) in math"
      end
      unbalanced_braces += 1 if m.count("{") != m.count("}")
      m_no_text = m.gsub(/\\text\{[^}]*\}/, "").gsub(/\\mathrm\{[^}]*\}/, "")
      unescaped_kw += 1 if m_no_text =~ SUSPECT_UNESCAPED
    end
  end

  quota_exceeded = math_count > MAX_MATH_PER_PAGE ? 1 : 0
  details << "math_count=#{math_count} exceeds GitHub safe cap #{MAX_MATH_PER_PAGE}" if quota_exceeded > 0

  # 5. Relative image link resolution
  missing_imgs = []
  text.scan(/!\[[^\]]*\]\(([^)]+)\)/).flatten.each do |target|
    next if target.start_with?("http://", "https://")
    resolved = File.expand_path(target, File.dirname(path))
    missing_imgs << target unless File.exist?(resolved)
  end

  # 6. Chapter attribution & clearance
  chapter_issues = 0
  if rel.start_with?("chapters/")
    chapter_issues += 1 unless text.include?("Primary Sources") || text.include?("Attribution")
    chapter_issues += 1 unless text.include?("Originality & IP Status:")
  end

  total = bangs + forbidden_chat + disallowed + (unclosed_display ? 1 : 0) +
          ctrl_chars + raw_angles + unescaped_kw + unbalanced_braces +
          tbl_mismatches + odd_dollars + caret_stars + bad_disp_fmt +
          italic_math + link_math + paren_bug + dash_bug + cm_escape_bug +
          quota_exceeded + missing_imgs.length + chapter_issues

  status = total.zero? ? "PASS" : "FAIL (#{total})"
  puts "[#{status}] #{rel} | math=#{math_count} | bangs=#{bangs} | dis=#{disallowed} | ^*=#{caret_stars} | cm_esc=#{cm_escape_bug} | $$fmt=#{bad_disp_fmt} | *$*=#{italic_math} | )$=#{paren_bug} | tbl_bad=#{tbl_mismatches} | imgs_bad=#{missing_imgs.length}"
  details.first(8).each { |d| puts "    DETAIL: #{d}" }
  missing_imgs.each { |m| puts "    MISSING IMAGE: #{m}" }
  total
end

def audit_svg(path)
  rel = path.sub("#{ROOT}/", "")
  text = File.read(path, encoding: "UTF-8")
  xml_ok = true
  xml_err = nil
  begin
    REXML::Document.new(text)
  rescue REXML::ParseException => e
    xml_ok = false
    xml_err = e.message.lines.first.to_s.strip
  end
  stripped = text.gsub(/<!--.*?-->/m, "")
  visible_text = stripped.scan(/<text[^>]*>(.*?)<\/text>/m).flatten.join(" ")
  bangs = visible_text.scan(/!/).length
  has_bg = text.include?("<rect")
  well_formed = text.strip.start_with?("<svg") && text.strip.end_with?("</svg>") && xml_ok
  total = bangs + (has_bg ? 0 : 1) + (well_formed ? 0 : 1)
  status = total.zero? ? "PASS" : "FAIL (#{total})"
  puts "[#{status}] #{rel} | bytes=#{text.bytesize} | visible_bangs=#{bangs} | bg_rect=#{has_bg} | xml_valid=#{xml_ok}#{xml_err ? " (#{xml_err})" : ""}"
  total
end

puts "=== SVH GITHUB TEXTBOOK AUDIT (GITHUB MATHJAX + REXML + TABLES) ==="
md_files = Dir.glob(File.join(ROOT, "**", "*.md")).sort
svg_files = (Dir.glob(File.join(ROOT, "figures", "*.svg")) + Dir.glob(File.join(ROOT, "Euler_Zeta4_Fifth_Power_Enumeration_Rational_Argand_Clocks", "figures", "*.svg"))).sort

issues = 0
md_files.each { |f| issues += audit_markdown(f) }
svg_files.each { |f| issues += audit_svg(f) }

puts "\nAudit complete: #{issues} issue(s) across #{md_files.length} Markdown file(s) and #{svg_files.length} SVG figure(s)."
exit(issues.zero? ? 0 : 1)
