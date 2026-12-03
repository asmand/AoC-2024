file_name = ARGV[0] || 'testinput.txt'
counts = {}
File.open(file_name).each do |line|
  line.strip!
  counts[line] = (counts[line] || 0) + 1
end
sorted_list = counts.keys.sort { |a,b| counts[a] <=> counts[b] }
puts "most common product is #{sorted_list.reverse[0..2].map(&:to_i).inject(:*)}"
puts "least common product is #{sorted_list[0..2].map(&:to_i).inject(:*)}"
