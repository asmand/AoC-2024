#!/usr/bin/env ruby
# Part 2: count squares whose 4 corners are trees (#) -- at ANY rotation.
#
# usage: ruby solve2.rb <map-file>
#
# Every square is written uniquely as {P, P+v, P+w, P+v+w} where the side
# vector v = (a, b) is canonicalised to a >= 1, b >= 0 and w = rot90ccw(v)
# = (-b, a); P is then the corner the two edges v and w both emanate from.
# So enumerating v over all (a,b) with a>=1,b>=0 and P over all grid points
# counts each square exactly once.
#
# Rows are big Integer bitmasks (bit c == column c), so "is P, P+v, P+w and
# P+v+w all trees" for a whole row at once is one AND of four shifted masks,
# and popcount adds up how many base columns P work for that row.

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

total = 0
1.upto(height - 1) do |a|
  0.upto(width - 1) do |b|
    lo = b            # base row must leave room for w's -b row step
    hi = height - 1 - a # ...and for v's +a row step
    break if lo > hi  # larger b only gets worse
    lo.upto(hi) do |r|
      m = masks[r] & (masks[r + a] >> b)
      next if m.zero?
      n = m & (masks[r - b] >> a) & (masks[r + a - b] >> (a + b))
      total += n.to_s(2).count("1") unless n.zero?
    end
  end
end

puts total
