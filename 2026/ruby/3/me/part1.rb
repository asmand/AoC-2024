if ARGV.length < 1
  puts 'Give file name as argument'
  return
end

file_name = ARGV[0]
forest = File.readlines(file_name).map { _1.strip.chars }

pp forest

def num_squares(forest, x, y)
  dx = x + 1
  dy = y + 1
  num = 0
  while dy < forest.length && dx < forest[0].length
    num += 1 if forest[y][dx] == '#' && forest[dy][x] == '#' && forest[dy][dx] == '#'
    dx += 1
    dy += 1
  end
  num
end

num = 0
forest.each_with_index do |row, y|
  row.each_with_index do |col, x|
    if forest[y][x] == '#'
      num += num_squares(forest, x, y)
    end
  end
end

puts "Number of squares found: #{num}"
