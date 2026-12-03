#!/usr/bin/env ruby
#
# Reads a file of IDs (whitespace-separated, usually one per line), then
# reports both:
#   * the product of the three most common IDs
#   * the product of the three least common IDs
#
# Usage: ruby top3.rb <filename>
#
# Ties on frequency are broken by first appearance in the file, so the
# results are deterministic.  (Tie-breaking only matters if the IDs in
# 3rd and 4th place have equal counts.)

filename = ARGV[0] or abort "usage: #{$PROGRAM_NAME} <filename>"
abort "no such file: #{filename}" unless File.exist?(filename)

counts = Hash.new(0)
rank   = {}      # id => order in which the ID was first seen
seen   = 0

File.foreach(filename) do |line|
  line.split.each do |token|
    abort "not an ID: #{token.inspect}" unless token.match?(/\A-?\d+\z/)
    counts[token] += 1
    rank[token] ||= seen += 1
  end
end

abort "fewer than 3 distinct IDs" if counts.size < 3

ordered = counts.sort_by { |id, count| [-count, rank[id]] }

most = ordered.first(3).map { |id, _| id.to_i }
least = ordered.sort_by { |id, count| [count, rank[id]] }.first(3).map { |id, _| id.to_i }

%w[most least].zip([most, least]) do |word, ids|
  puts "three #{word} common: #{ids.join(', ')}"
  puts ids.join(" x ") + " = " + ids.inject(:*).to_s
end
