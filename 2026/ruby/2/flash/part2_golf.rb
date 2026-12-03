#!/usr/bin/env ruby
# Part 2, code-golf edition (one statement per line).
# a[k] = count of the color k waypoints ahead (k=0 = our own color), so `rotate!` keeps
# that "ahead" indexing valid after every move and the greedy pick is the k in [0,5,4,3,2,1]
# that still has stock left; such a move costs (k-1)%6+1 (i.e. k==0 means a full lap).
t = File.read ARGV[0]
a = %w[r o y g b v].map { |c| t.count c }
s = 0
while i = [0, *5.downto(1)].find { |k| a[k] > 0 }
  a.rotate! i
  a[0] -= 1
  s += (i - 1) % 6 + 1
end
p s
