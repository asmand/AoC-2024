# NOT WORKING, INVALID APPROACH

if ARGV.length < 1
  puts 'Give file name as argument'
  return
end

file_name = ARGV[0]
forest = File.readlines(file_name).map { _1.strip.chars }

pp forest

def num_squares(forest, x, y)
  dx = x + 1
  dy = y
  num = 0
  a = [x,y]
  while dy < forest.length && dx < forest[0].length
    if forest[dy][dx] == '#'
      # potential square
      b = [dx, dy]
      c = [x+(y-dy), y+(dx-x)]
      # d = [dx-x, dx]
      d = [x-(dx-x), y+(dx-x)]
      coords = [a, b, c, d]
      puts "#{[a,b,c,d].flat_map {_1}.all?{_1 >= 0 && _1 < forest.length} }"

      puts "checking (#{a}), (#{b}), (#{c}), (#{d})"
      if coords.uniq.length == 4 && coords.flat_map{_1}.all?{_1 >= 0 && _1 < forest.length} && forest[y+(dx-x)][x+(y-dy)] == '#' && forest[y+(dx-x)][x-(dx-x)] == '#'
        num += 1
        puts "found!"
      end
    end
    dx += 1
    if dx >= forest[0].length
      dx = x + 1
      dy += 1
    end
  end
  num
end

# #..#..#
# .......
# .......
# #..#..#
# .......
# .......
# #..#..#

# 0,0    3,0    3,3      0,3
# 0,0    6,3    0,6     -6,3
# 0,3    3,3    0,6      3,6
# 3,3    6,3    3,6      6,6
# 3,0    6,3    0,3      3,6

# ....#..
# .......
# #......
# .......
# ......#
# .......
# ..#....

# (4,0), (0,2), (6,4), (2,6)

# (4 , 0), (6 , 4 ), (0,    2),   (2,6)
#  x , y    dx, dy    y, dx - x   dx - x, dx


# .#...
# ....#
# .....
# #....
# ...#.

# (1, 0), (4, 1), (0, 3), (3,4)
# x   y    dx dy   y, dx - x

num = 0
forest.each_with_index do |row, y|
  row.each_with_index do |col, x|
    if forest[y][x] == '#'
      puts "First at (#{x}, #{y})"
      num += num_squares(forest, x, y)
    end
  end
end

puts "Number of squares found: #{num}"
