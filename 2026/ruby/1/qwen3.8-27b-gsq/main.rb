#!/usr/bin/env ruby

# Reads a list of IDs from the file given as ARGV[0].
# Prints the product of the three most common IDs,
# then the product of the three least common IDs.

file = ARGV.fetch(0) { abort "usage: #{File.basename($PROGRAM_NAME)} <input-file>" }

counts = Hash.new(0)
File.foreach(file) do |line|
  line = line.strip
  next if line.empty?
  counts[line.to_i] += 1
end

ranked = counts.sort_by { |id, count| [-count, id] }
top_three    = ranked.first(3).map(&:first)
bottom_three = ranked.last(3).map(&:first)

puts top_three.reduce(:*)
puts bottom_three.reduce(:*)
