#!/usr/bin/env ruby
# frozen_string_literal: true
# SVH GitHub Textbook Repository Auditor
# Verifies:
#   1. Zero non-factorial exclamation points in Markdown prose and SVG labels
#   2. Zero forbidden \widehat{\mathbb{C}} notation (must use capital \Phi)
#   3. Balanced display math ($$) blocks
#   4. Every relative Markdown image path resolves to an existing file on disk
#   5. Required 17 U.S.C. § 102(b) originality & primary sources blocks in chapters

require "rexml/document"

ROOT = File.expand_path("..", __dir__)

def audit_markdown(path)
  rel = path.sub("#{ROOT}/", "")
  text = File.read(path, encoding: "UTF-8")

  # Strip standard Markdown image syntax ![alt](url), HTML comments, and n! factorials
  cleaned = text.gsub(/!\[[^\]]*\]\([^)]+\)/, "")
                .gsub(/<!--.*?-->/m, "")
                .gsub(/\[!(?:NOTE|TIP|IMPORTANT|WARNING|CAUTION)\]/, "")
                .gsub(/\b[a-zA-Z0-9]+!/, "")
  bangs = cleaned.scan(/!/)
  forbidden_chat = text.scan(/\\widehat\{\\mathbb\{C\}\}/)
  display_delims = text.scan(/^\$\$\s*$/).length
  unclosed_display = display_delims.odd?

  # Verify all relative image references exist
  missing_imgs = []
  text.scan(/!\[[^\]]*\]\(([^)]+)\)/).flatten.each do |target|
    next if target.start_with?("http://", "https://")
    resolved = File.expand_path(target, File.dirname(path))
    missing_imgs << target unless File.exist?(resolved)
  end

  chapter_issues = 0
  if rel.start_with?("chapters/")
    has_sources = text.include?("Primary Sources") || text.include?("Attribution")
    has_clearance = text.include?("Originality & IP Status:")
    chapter_issues += 1 unless has_sources
    chapter_issues += 1 unless has_clearance
  end

  total = bangs.length + forbidden_chat.length + (unclosed_display ? 1 : 0) + missing_imgs.length + chapter_issues
  status = total.zero? ? "PASS" : "FAIL (#{total})"
  puts "[#{status}] #{rel} | words=#{text.split.length} | bangs=#{bangs.length} | forbidden_chat=#{forbidden_chat.length} | display_blocks=#{display_delims / 2}#{unclosed_display ? ' (UNCLOSED)' : ''} | missing_imgs=#{missing_imgs.length}"
  missing_imgs.each { |m| puts "    MISSING IMAGE: #{m}" }
  total
end

def audit_svg(path)
  rel = path.sub("#{ROOT}/", "")
  text = File.read(path, encoding: "UTF-8")
  # Strict XML parse validation using REXML
  xml_ok = true
  xml_err = nil
  begin
    REXML::Document.new(text)
  rescue REXML::ParseException => e
    xml_ok = false
    xml_err = e.message.lines.first.to_s.strip
  end
  # Strip XML comments and check visible text nodes for exclamation marks
  stripped = text.gsub(/<!--.*?-->/m, "")
  visible_text = stripped.scan(/<text[^>]*>(.*?)<\/text>/m).flatten.join(" ")
  bangs = visible_text.scan(/!/)
  has_bg = text.include?("<rect")
  well_formed = text.strip.start_with?("<svg") && text.strip.end_with?("</svg>") && xml_ok
  total = bangs.length + (has_bg ? 0 : 1) + (well_formed ? 0 : 1)
  status = total.zero? ? "PASS" : "FAIL (#{total})"
  puts "[#{status}] #{rel} | bytes=#{text.bytesize} | visible_bangs=#{bangs.length} | bg_rect=#{has_bg} | xml_valid=#{xml_ok}#{xml_err ? " (#{xml_err})" : ""}"
  total
end

puts "=== SVH GITHUB TEXTBOOK AUDIT ==="
md_files = Dir.glob(File.join(ROOT, "**", "*.md")).sort
svg_files = Dir.glob(File.join(ROOT, "figures", "*.svg")).sort

issues = 0
md_files.each { |f| issues += audit_markdown(f) }
svg_files.each { |f| issues += audit_svg(f) }

puts "\nAudit complete: #{issues} issue(s) across #{md_files.length} Markdown file(s) and #{svg_files.length} SVG figure(s)."
exit(issues.zero? ? 0 : 1)
