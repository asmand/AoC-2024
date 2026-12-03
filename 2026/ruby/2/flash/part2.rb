#!/usr/bin/env ruby
# Part 2: rearrange the program so each move is as long as possible.
# Greedy: at every step, among the instructions still available, pick the color
# whose next waypoint is furthest ahead (6 for the current color, then 5, 4, ...).
#
# Usage: ruby part2.rb <program-file>   (also prints the rearranged program)

CYCLE = "roygbv"
LEN = CYCLE.length
INDEX = {}
CYCLE.each_char.with_index { |c, i| INDEX[c] = i }

path = ARGV[0]
abort "usage: #{$PROGRAM_NAME} <program-file>" if path.nil?
program = File.read(path).gsub(/[^roygbv]/, "")

# Multiset of available instructions.
left = Hash.new(0)
program.each_char { |c| left[c] += 1 }

pos = 0
total = 0
rearranged = String.new

program.length.times do
  # Candidate colors ordered by how far they would move us (6, 5, 4, 3, 2, 1).
  best = nil
  LEN.downto(1).each do |dist|
    c = CYCLE[(pos + dist) % LEN]
    if left[c] > 0
      best = [c, dist]
      break
    end
  end
  abort "no instruction left" if best.nil?

  c, dist = best
  left[c] -= 1
  rearranged << c
  pos += dist
  total += dist
end

puts total
puts rearranged unless ENV["QUIET"]
