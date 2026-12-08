SEQ = %w(r o y g b v)

c1 = 'rgbrgbrgbr'
c2 = '?rv'
c3 = 'o??v???y'
c4 = '??bg?v??'
c5 = '??b?????'
c6 = '???'
c7 = '???bbg'
test_input = [c1, c2, c3, c4, c5, c6, c7]

@failed_prefixes = []

def check_pattern(code, offset, pattern)
  to_test = code[offset...(offset + pattern.length)] 
  to_test.each_index.all? do |index|
    to_test[index] == '?' || to_test[index] == pattern[index]
  end
end

def testing_loop(code, pattern)
  mutable_pattern = pattern
  puts "testing pattern #{mutable_pattern}" # if pattern.length == 16
  check = 0
  puts "against #{code[check...(check + mutable_pattern.length)]}" # if pattern.length == 16
  while check_pattern(code, check, mutable_pattern) && check + mutable_pattern.length <= code.length && mutable_pattern.length > 0
    puts "we have a match at check #{check}" # if pattern.length == 16
    check = check + mutable_pattern.length
    mutable_pattern = mutable_pattern[0...code.length - check]
    puts "next check at #{check} with #{mutable_pattern} is against #{code[check...(check + mutable_pattern.length)]}" # if pattern.length == 16
  end
  if check == code.length
    puts 'we have a validated pattern' # if pattern.length == 16
    puts "and the winner is #{pattern}" # if pattern.length == 16
    puts "for #{code} the winner is #{pattern}" # if pattern.length == 16
    return pattern
  else
    puts "failed with #{mutable_pattern} on index #{check}, code #{code}" #ignoring #{pattern[0...offset+index]}"
      # if index < pattern.length - 1
      #   @failed_prefixes << pattern[0...index]
      # end
    puts 'did not reach the end' # if pattern.length == 16
  end 
end

def doit(code)
  1.upto(code.length) do |chunk|
    puts "trying pattern length #{chunk}"
    pattern = code[0...chunk]
    mutable_pattern = pattern
    wildcards = pattern.count('?')
    if wildcards > 0
      combos = SEQ.repeated_permutation(wildcards)
      puts 'here'
      combos.each do |combo|
        puts "testing combo #{combo}" # if pattern.length == 16
        mutated_pattern = mutable_pattern.dup
        puts "original pattern #{mutable_pattern}" # if pattern.length == 16
        instances = mutated_pattern.each_index.select { mutated_pattern[_1] == '?'}
        instances.each_with_index { mutated_pattern[_1] = combo[_2] }
        puts "mutated pattern #{mutated_pattern}" # if pattern.length == 16
        if @failed_prefixes.any? { mutable_pattern.start_with? _1 }
          puts "ignoring #{mutable_pattern}"
          next
        end
        res = testing_loop(code, mutated_pattern)
        unless res.nil?
          puts 'YAY' # if pattern.length == 16
          return res.length
        end
      end
    else
      puts 'no wildcards'
      res = testing_loop(code, mutable_pattern)
      unless res.nil?
        puts 'YAY'
        return res.length
      end
    end
  end
  puts 'No pattern found'
end

# if ARGV[0]
#   inputs = File.read(ARGV[0]).tr("\n", '')
#   pp inputs
#   puts "print cost is #{doit(inputs.chars)}"
# else
#   puts "print cost is #{test_input.sum { doit(_1.chars)}}"
# end
doit(c3.chars)