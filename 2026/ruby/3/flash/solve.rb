#!/usr/bin/env ruby
# Counts the squares of the map: every grid position holds a tree (#) or ground (.).
# A square is 4 trees sitting on the 4 corners of a grid-aligned square.
#
# usage: ruby solve.rb <map-file>
#
# Method: each row becomes one big Integer bitmask (bit c == column c).
# For a pair of rows d apart, `m = row_top & row_bottom` is the set of columns
# that have a tree in both rows; `m & (m >> d)` then has bit c set iff columns
# c and c+d are both in m, i.e. one square of side d. Popcount sums them up.

path = ARGV[0]
abort "usage: #{$PROGRAM_NAME} <map-file>" if path.nil?

rows = []
File.binread(path).each_line do |line|
  line = line.chomp
  next if line.empty?
  rows << line
end

masks = rows.map do |row|
  m = 0
  row.each_char.with_index { |ch, c| m |= 1 << c if ch == "#" }
  m
end

height = rows.size
width  = rows.map(&:size).max
max_d  = [height - 1, width - 1].min

total = 0
masks.each_index do |r|
  d_min = r - (width - 1)
  d_min = 1 if d_min < 1
  d_max = max_d < r ? max_d : r
  d_min.upto(d_max) do |d|
    both = masks[r] & masks[r - d]
    next if both.zero?
    hits = both & (both >> d)
    total += hits.to_s(2).count("1") unless hits.zero?
  end
end

puts total
