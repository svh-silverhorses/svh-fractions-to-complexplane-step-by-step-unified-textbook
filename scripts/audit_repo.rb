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
#   7. Balanced display math ($$) blocks, balanced braces, and consistent table columns
#   8. Every relative Markdown image path resolves to an existing file on disk
#   9. Strict REXML XML parse validity on every SVG figure
#  10. Required 17 U.S.C. § 102(b) originality & primary sources blocks in chapters

require "rexml/document"

ROOT = File.expand_path("..", __dir__)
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
                .gsub(/\b[a-zA-Z0-9]+!/, "")
  bangs = cleaned.scan(/!/).length

  # 2. Forbidden notation & disallowed GitHub MathJax macros
  forbidden_chat = text.scan(/\\widehat\{\\mathbb\{C\}\}/).length
  disallowed = text.scan(DISALLOWED_MACROS).length

  # 3. Balanced display math blocks
  display_delims = text.scan(/^\$\$\s*$/).length
  unclosed_display = display_delims.odd?

  # 4. Line-by-line control chars, raw angles in math, unescaped keywords, table consistency
  ctrl_chars = 0
  raw_angles = 0
  unescaped_kw = 0
  unbalanced_braces = 0
  tbl_mismatches = 0
  odd_dollars = 0

  in_code = false
  in_disp = false
  expected_cols = nil

  lines.each_with_index do |line, idx|
    ctrl_chars += 1 if line =~ /[\x00-\x08\x0B\x0C\x0E-\x1F]/
    s = line.strip
    if s.start_with?("```")
      in_code = !in_code
      expected_cols = nil
      next
    end
    next if in_code

    if s == "$$"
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
        no_code = line.gsub(/`[^`]*`/, "")
        odd_dollars += 1 if no_code.scan(/(?<!\\)\$/).length.odd?
        no_code.scan(/\$([^\$]+)\$/).flatten
      end

    chunks.each do |m|
      raw_angles += 1 if m =~ /[<>]/
      unbalanced_braces += 1 if m.count("{") != m.count("}")
      m_no_text = m.gsub(/\\text\{[^}]*\}/, "").gsub(/\\mathrm\{[^}]*\}/, "")
      unescaped_kw += 1 if m_no_text =~ SUSPECT_UNESCAPED
    end
  end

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
          tbl_mismatches + odd_dollars + missing_imgs.length + chapter_issues

  status = total.zero? ? "PASS" : "FAIL (#{total})"
  puts "[#{status}] #{rel} | words=#{text.split.length} | bangs=#{bangs} | disallowed=#{disallowed} | ctrl=#{ctrl_chars} | raw_ang=#{raw_angles} | unesc_kw=#{unescaped_kw} | tbl_bad=#{tbl_mismatches} | missing_imgs=#{missing_imgs.length}"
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
svg_files = Dir.glob(File.join(ROOT, "figures", "*.svg")).sort

issues = 0
md_files.each { |f| issues += audit_markdown(f) }
svg_files.each { |f| issues += audit_svg(f) }

puts "\nAudit complete: #{issues} issue(s) across #{md_files.length} Markdown file(s) and #{svg_files.length} SVG figure(s)."
exit(issues.zero? ? 0 : 1)
