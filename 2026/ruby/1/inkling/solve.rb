#!/usr/bin/env ruby

# Reads a file containing one ID per line, finds the three most frequent
# IDs and the three least frequent ones, and prints each group's product.
# First output line: most common product; second line: least common product.
#
# Usage: ruby solve.rb <filename>

if ARGV.length != 1
  warn "Usage: ruby #{File.basename($PROGRAM_NAME)} <filename>"
  exit 1
end

counts = Hash.new(0)
File.foreach(ARGV[0], encoding: 'bom|UTF-8') do |line|
  id = line.strip
  next if id.empty?
  counts[id] += 1
end

unless counts.size >= 3
  warn "Need at least three distinct IDs in #{ARGV[0]} (found #{counts.size})"
  exit 1
end

# Sort most-common group by frequency desc (ties: numeric ID asc);
# least-common group by frequency asc (same tiebreak for determinism).
top3 = counts.sort_by { |id, count| [-count, id.to_i] }.first(3)
bottom3 = counts.sort_by { |id, count| [count, id.to_i] }.first(3)

def numeric_id!(id, source)
  Integer(id)
rescue ArgumentError
  warn "ID #{id.inspect} in #{source} is not a number"
  exit 1
end

puts top3.map { |id, _| numeric_id!(id, ARGV[0]) }.reduce(:*)
puts bottom3.map { |id, _| numeric_id!(id, ARGV[0]) }.reduce(:*)

