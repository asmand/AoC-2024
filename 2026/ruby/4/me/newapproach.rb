SEQ = %w(r o y g b v)

def testing_loop(code, pattern)
  code.each_slice(pattern.length) do |slice|
    slice.each_with_index do |char, i|
      next if char == '?' || char == pattern[i]
      return false
    end
  end
  true
end


def match_pattern(code, pattern)
  mutable_pattern = pattern
  wildcards = pattern.count('?')
  if wildcards > 0
    combos = SEQ.repeated_permutation(wildcards)
    combos.each do |combo|
      mutated_pattern = mutable_pattern.dup
      instances = mutated_pattern.each_index.select { mutated_pattern[_1] == '?'}
      instances.each_with_index { mutated_pattern[_1] = combo[_2] }
      if testing_loop(code, mutated_pattern)
        return mutable_pattern.length
      end
    end
  else
    if testing_loop(code, mutable_pattern)
      return mutable_pattern.length
    end
  end
  puts 'No pattern found'
  0
end

def preprocess_pattern(code, pattern)
  code.each_slice(pattern.length) do |slice|
    slice.each_with_index do |char, index| 
      next if char == pattern[index] || char == '?'
      if pattern[index] == '?'
        pattern[index] = char
      else
        return
      end
    end
  end  
  pattern
end

def preprocess(code)
  candidates = code.each_index.map do |i|
    preprocess_pattern(code, code[0..i])
  end.compact
  puts "preprocessing done, found #{candidates.length} candidates"
  candidates.each do 
    res = match_pattern(code, _1)
    if res.to_i > 0
      puts "Found the answer: #{_1.length}"
      return
    end
  end
  puts 'Did not find a solution'
end

if ARGV[0]
  inputs = File.read(ARGV[0]).tr("\n", '')
  preprocess(inputs.chars)
else
  'Give input file'
end
