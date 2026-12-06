#!/usr/bin/env ruby
# Reference implementation (slow, O(T * H * W)): used only to cross-check solve2.rb.
path = ARGV[0]
rows = File.binread(path).each_line.map(&:chomp).reject(&:empty?)
h = rows.size
w = rows[0].size
tree = Array.new(h) { Array.new(w, false) }
h.times { |r| w.times { |c| tree[r][c] = true if rows[r][c] == "#" } }

n = 0
h.times do |r|
  w.times do |c|
    next unless tree[r][c]
    (1..h - 1).each do |a|
      (0..w - 1).each do |b|
        next if r - b < 0 || r + a >= h || r + a - b >= h
        [[r + a, c + b], [r - b, c + a], [r + a - b, c + b + a]].all? { |y, x|
          y >= 0 && y < h && x >= 0 && x < w && tree[y][x]
        } and n += 1
      end
    end
  end
end
puts n
