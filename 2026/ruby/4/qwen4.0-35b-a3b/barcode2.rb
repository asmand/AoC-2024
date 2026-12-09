#!/usr/bin/env ruby
# Removes newlines to form one giant barcode, then finds the minimum
# instruction count needed to reproduce it.

if ARGV.empty?
  puts "Usage: ruby barcode2.rb <filename>"
  exit 1
end

filename = ARGV[0]
unless File.exist?(filename)
  puts "File not found: #{filename}"
  exit 1
end

content = File.read(filename).delete("\n")

def min_instructions(pattern)
  n = pattern.length
  (1..n).each do |len|
    groups = Array.new(len) { [] }
    pattern.each_char.with_index do |c, i|
      next if c == '?'
      groups[i % len] << c
    end
    ok = groups.all? { |g| g.uniq.length <= 1 }
    return len if ok
  end
  1
end

puts min_instructions(content)