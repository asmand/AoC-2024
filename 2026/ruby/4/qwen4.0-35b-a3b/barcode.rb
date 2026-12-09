#!/usr/bin/env ruby
# Reads a filename, computes the minimum instruction count per barcode line,
# and prints the total.

if ARGV.empty?
  puts "Usage: ruby barcode.rb <filename>"
  exit 1
end

filename = ARGV[0]
unless File.exist?(filename)
  puts "File not found: #{filename}"
  exit 1
end

lines = File.readlines(filename).map(&:chomp).reject(&:empty?)

def min_instructions(pattern)
  n = pattern.length
  (1..n).each do |len|
    # For each residue class mod len, gather all known colors at positions
    # congruent to that residue. If any residue class has two distinct known
    # colors, it's a conflict; otherwise the candidate length works.
    groups = Array.new(len) { [] }
    pattern.each_char.with_index do |c, i|
      next if c == '?'
      groups[i % len] << c
    end
    ok = groups.all? { |g| g.uniq.length <= 1 }
    return len if ok
  end
  1 # fully-illegible / empty pattern falls back to 1
end

total = lines.sum { |line| min_instructions(line) }
puts total