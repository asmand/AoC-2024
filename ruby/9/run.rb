if ARGV.length < 1
  puts 'Give file name as argument'
  return
end
file_name = ARGV[0]

input = File.read(file_name).strip

res = ''
input.chars.each_with_index do |char, index|
  if index % 2 == 0
    id = (index / 2).to_s
    res += (0...char.to_i).collect { id.to_s }.join
  else
    res += (0...char.to_i).collect { '.' }.join
  end
end 

def seek(input, start, target)
  current = start
  while input[current] != target && current < input.length
    current += 1
  end
  current
end

def anti_seek(input, start, target)
  current = start
  while input[current] == target && current > 0
    current -= 1
  end
  current
end

start = 0
stop = res.length - 1

while start < stop
  puts res
  start = seek(res, start, '.')
  stop = anti_seek(res, stop, '.')
  if start < stop
    res[start] = res[stop] 
    res[stop] = '.'
  end
end

puts res

checksum = res.chars.each_with_index.reduce(0) { |sum, (char, index)| sum + char.to_i * index }

puts "checksum is #{checksum}"
