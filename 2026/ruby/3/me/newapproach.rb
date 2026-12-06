if ARGV.length < 1
  puts 'Give file name as argument'
  return
end

file_name = ARGV[0]
forest = File.readlines(file_name).map { _1.strip.chars }

class Tree
  include Comparable
  attr_accessor :x, :y, :distances
  def initialize(x,y)
    @x = x
    @y = y
    @distances = {}
  end
  
  def <=>(other)
    [@x, @y] <=> [other.x, other.y]
  end
  
  def to_s
    "(#{@x}, #{@y})"
  end
  alias inspect to_s

  def has_neighbour(neighbour, distance)
    (@distances[distance] || []).include? neighbour
  end
end

def is_square(tree, neighbour_1, neighbour_2, diagonal, distance)
  neighbour_1.has_neighbour(neighbour_2, distance * 2) && diagonal.has_neighbour(neighbour_1, distance) && diagonal.has_neighbour(neighbour_2, distance)
end

def find_squares(tree, all_neighbours, diagonals, distance)
  squares = []
  all_neighbours.combination(2).each do |neighbours|
    diagonals.each do |diagonal|
      if is_square(tree, neighbours[0], neighbours[1], diagonal, distance)
        squares += [([tree] + neighbours + [diagonal]).sort]
      end
    end
  end
  squares
end

trees = []
forest.each_with_index do |row, y|
  row.each_with_index do |col, x|
    if forest[y][x] == '#'
      trees << Tree.new(x,y)
    end
  end
end

trees.each_with_index do |tree, ti|
  trees.each_with_index do |target, tti|
    next if ti == tti
    dis_key = (tree.x - target.x)**2 + (tree.y - target.y)**2
    tree.distances[dis_key] = (tree.distances[dis_key] || []) << target
  end
end

res = []
trees.each do |tree|
  tree.distances.each do |distance, neighbours|
    if neighbours.length >= 2
      diagonals = tree.distances[distance + distance]
      if diagonals && diagonals.length >= 1
        all = find_squares(tree, neighbours, diagonals, distance).compact
        all.each do |s|
          res << s.sort.map {[_1.x, _1.y]}
        end
      end
    end
  end
end

puts "Found #{res.length} squares, but only #{res.uniq.length} unique"
