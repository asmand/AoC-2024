#!/usr/bin/env ruby
# Robot traveling along the repeating waypoint pattern: r o y g b v r o y g b v ...
# Each instruction says which color to go to next; the robot always walks to the
# very next waypoint of that color (at least 1 step forward).
#
# Usage: ruby solution.rb <program-file>

CYCLE = "roygbv"
INDEX = {}
CYCLE.each_char.with_index { |c, i| INDEX[c] = i }

path = ARGV[0]
abort "usage: #{$PROGRAM_NAME} <program-file>" if path.nil?
program = File.read(path).gsub(/[^roygbv]/, "")

pos = 0    # start at a red waypoint (index 0)
total = 0

program.each_char do |c|
  step = (INDEX[c] - pos) % CYCLE.length
  step = CYCLE.length if step.zero? # next waypoint of same color is one full cycle ahead
  pos += step
  total += step
end

puts total
