#!/usr/bin/env ruby
# Count grid-aligned squares whose four corner cells are trees (#).

abort("usage: #{$PROGRAM_NAME} MAP_FILE") unless ARGV[0]

lines = File.readlines(ARGV[0], chomp: true).reject(&:empty?)
abort("map file is empty") if lines.empty?

grid = lines.map(&:chars)

# Pairing over the smaller dimension keeps the quadratic part small.
grid = grid.transpose if grid.length < grid.first.length

height = grid.length
width  = grid.first.length

# col_masks[c] has bit r set when row r, column c contains a tree.
col_masks = Array.new(width, 0)
grid.each_with_index do |row, r|
  row.each_with_index do |ch, c|
    next unless ch == "#"
    col_masks[c] |= (1 << r)
  end
end

total = 0

(0...width).each do |c1|
  m1 = col_masks[c1]
  next if m1.zero?

  ((c1 + 1)...width).each do |c2|
    d = c2 - c1
    both = m1 & col_masks[c2] # rows where both columns have a tree
    next if both.zero?

    # A square of side length d exists for every row r such that rows r and
    # r + d are both in `both`. Shifting aligns those pairs.
    x = both & (both >> d)
    while x.positive?
      x &= x - 1
      total += 1
    end
  end
end

puts total