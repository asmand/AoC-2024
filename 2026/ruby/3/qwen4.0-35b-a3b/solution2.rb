#!/usr/bin/env ruby
# Count squares whose four corner cells are trees (#), allowing any rotation.

abort("usage: #{$PROGRAM_NAME} MAP_FILE") unless ARGV[0]

lines = File.readlines(ARGV[0], chomp: true).reject(&:empty?)
abort("map file is empty") if lines.empty?

height = lines.length
width  = lines.first.length

occupied = Array.new(height * width, false)
points   = [] # [row, col] for every tree

lines.each_with_index do |line, r|
  line.chars.each_with_index do |ch, c|
    next unless ch == "#"
    occupied[r * width + c] = true
    points << [r, c]
  end
end

# A square is uniquely determined by one of its diagonals. For every pair of
# tree cells treated as opposite corners, compute the other two corners and
# check whether they are trees too. Each real square has exactly two diagonals,
# so it is found twice; divide the final count by 2.
found = 0

(0...points.length).each do |i|
  r1, c1 = points[i]

  ((i + 1)...points.length).each do |j|
    r2, c2 = points[j]

    dx = c2 - c1
    dy = r2 - r1
    sx = c1 + c2 # doubled center x (column)
    sy = r1 + r2 # doubled center y (row)

    # Other diagonal endpoints: rotate the half-diagonal by +/- 90 degrees.
    b_row_num = sy - dx
    b_col_num = sx + dy
    next unless b_row_num.even? && b_col_num.even?

    br = b_row_num / 2
    bc = b_col_num / 2
    next unless br >= 0 && br < height && bc >= 0 && bc < width
    next unless occupied[br * width + bc]

    d_row = (sy + dx) / 2
    d_col = (sx - dy) / 2
    next unless d_row >= 0 && d_row < height && d_col >= 0 && d_col < width
    next unless occupied[d_row * width + d_col]

    found += 1
  end
end

puts found / 2