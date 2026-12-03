WP = %w(r o y g b v)

def calculate_distance(program)
  program.chars.reduce(0) do |dist, node|
    target = WP.index(node)
    current = dist % WP.length
    next dist + distance(current, target)
  end
end

def distance(current, target)
  return WP.length if target == current
  return (target - current) if target > current
  return (WP.length - current + target) if current > target
end

def part2(program)
  chars = program.strip.chars
  dist = 0
  current_char = 'r'
  current = WP.index(current_char)
  target = current
  while chars.length > 0
    i = chars.index(current_char)
    if i.nil?
      ci = WP.index(current_char) - 1
      current_char = ci < 0 ? WP.last : WP[ci]
      target = WP.index(current_char)
    else
      dist += distance(current, target)
      current = target
      chars.delete_at(i)
    end
  end
  dist
end

p1 = 'roygbv'
p2 = 'vbgyor'
p3 = 'vvvvvv'

for i in 1..3
  dist = calculate_distance(eval("p#{i}"))
  puts "Distance ##{i}: #{dist}"
end

routes = ['rybryb', 'vrvbvg', 'groovyyoyo', 'roygbvroygbvroygbv']
routes.each do |route|
  puts "sorted dist of #{route} is #{part2(route)}"
end

if ARGV[0]
  data = File.read(ARGV[0]).strip
  dist = calculate_distance(data)
  puts "Distance of input file is #{dist}"
  dist2 = part2(data)
  puts "Sorted distance of input file is #{dist2}"
end
