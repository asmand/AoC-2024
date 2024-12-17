if ARGV.length < 1
  puts 'Give file name as argument'
  return
end
file_name = ARGV[0]

input = File.read(file_name).strip

def setup_disk(input)
  disk = []
  input.chars.each_with_index do |char, index|
    if index % 2 == 0
      id = (index / 2)
      char.to_i.times { disk << id }
    else
      char.to_i.times { disk << '.' }
    end
  end 
  disk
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

def seek_empty_block(input, length, stop)
  current_length = 0
  current_start_index = 0
  input.each_with_index do |block, index|
    return nil if index >= stop
    if block == '.'
      current_start_index = index if current_start_index == 0
      current_length += 1
      return current_start_index if current_length >= length
    else
      current_start_index = 0
      current_length = 0
    end
  end
  return nil
end

def seek_next_file(input, start)
  current_end = start
  current_start = start
  current_file = '.'
  while input[current_end] == '.' && current_file == '.' && current_end > 0
    current_end -= 1
  end
  return nil if current_end <= 0

  current_file = input[current_end]
  current_start = current_end
  while input[current_start] == current_file && current_start >= 0
    current_start -= 1
  end
  return [current_start + 1, current_end - current_start]
end

def part_1(input)
  disk = setup_disk(input)
  start = 0
  stop = disk.length - 1
  while start < stop
    start = seek(disk, start, '.')
    stop = anti_seek(disk, stop, '.')
    if start < stop
      disk[start] = disk[stop] 
      disk[stop] = '.'
    end
  end
  checksum = disk.each_with_index.reduce(0) { |sum, (char, index)| sum + char.to_i * index }
  puts "checksum is #{checksum}"
end

def part_2(input)
  disk = setup_disk(input)
  stop = disk.length - 1
  percent = 100
  puts "Countdown: "
  while stop > 0
    next_file = seek_next_file(disk, stop)
    if next_file.nil?
      stop = -1
    else
      file_start = next_file[0]
      file_length = next_file[1]
      pr = ((file_start.to_f / disk.length) * 100).to_i
      if pr < percent
        print "#{pr}   "
        percent = pr 
      end
      stop = file_start - 1
      empty_start = seek_empty_block(disk, file_length, file_start)
      unless empty_start.nil?
        (0...file_length).each { disk[empty_start + _1] = disk[file_start + _1]; disk[file_start + _1] = '.' }
      end
    end
  end
  checksum = disk.each_with_index.reduce(0) { |sum, (char, index)| sum + char.to_i * index }
  puts "checksum is #{checksum}"
end

part_1(input)

part_2(input)