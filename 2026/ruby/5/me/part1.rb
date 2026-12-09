# [A]: When pressed, appends A to the displayed value. (If the displayed value was 0, it is replaced with A instead.) So, if the screen currently shows 0, pushing [3] once would change the value to 3, and pushing it a second time would change the value to 33.
# [*A]: When pressed, multiplies the displayed value by A. If the screen currently shows 0, pushing [*11] once would leave the value as 0; if the screen currently shows 123, pushing [*11] would change the value to 1353.
# [/A]: When pressed, divides the displayed value by A, rounded down. If the screen currently shows 118, pushing [/7] would change the value to 16; pushing [/7] again would change the value to 2.
# [A->B]: When pressed, replaces all instances of A in the displayed value with B. If the screen currently shows 101, pushing [1->8] would change the value to 808. If the screen currently shows 0, pushing [0->8] would change the value to 8.
# [oct]: When pressed, replaces the displayed value with the digits of its octal representation. If the screen currently shows 123, pushing [oct] would change the value to 173; pushing [oct] a second time would change the value to 255.
# [bksp]: When pressed, removes the rightmost digit of the displayed value. (If the displayed value only had one digit, the value becomes 0 instead.) If the screen currently shows 26, pushing [bksp] would change the value to 2; pushing [bksp] a second time would change the value to 0, and pushing [bksp] again would leave the value as 0.

$known_nodes = {}

class Node
  attr_accessor :value, :lambdas, :neighbour_values

  def initialize(value, lambdas, level)
    @value = value
    @lambdas = lambdas
    @neighbour_values = Array.new(lambdas.length)
    if level > 0
      calculate(level)
    end
  end

  def calculate(level)
    puts "calculating every possible value"
    lambdas.each_with_index do |lmbd, i|
      if !@neighbour_values[i].nil?
        puts "already found for index #{i}"
        $known_nodes[res].calculate(level - 1)
      else
        res = lmbd.call(value)
        puts "for operator #{i} we got result #{res} from #{value}"
        @neighbour_values[i] = res
        $known_nodes[res] = Node.new(res, lambdas, level - 1)
      end
    end
  end
end

def lambda_builder(operator, *parameters)
  case operator
  when ''
    return ->(value) { (value.to_s + parameters[0].to_s).to_i }
  when '*'
    return ->(value) { value * parameters[0] }
  when '/'
    return ->(value) { value / parameters[0] }
  when '->'
    return ->(value) { value.to_s.gsub(parameters[0], parameters[1]).to_i }
  when 'oct'
    return ->(value) { value.to_s(8).to_i }
  when 'bksp'
    return ->(value) { value.to_s[0...-1].to_i }
  else
    raise "Unknown operator #{operator}"
  end
end

def preprocess(buttons)
  buttons.map do |button|
    # [op]number
    ptrn = /^([*\/]*)([0-9]+$)/
    hit = ptrn.match(button)
    if !hit.nil?
      next lambda_builder(hit[1], hit[2].to_i)
    end
    ptrn = /([0-9]+)->([0-9]+)/
    hit = ptrn.match(button)
    if !hit.nil?
      next lambda_builder('->', hit[1], hit[2])
    end
    if button == 'oct'
      next lambda_builder('oct')
    elsif button == 'bksp'
      next lambda_builder('bksp')
    else
      exit("invalid button #{button}")
    end
  end
end

if ARGV[0]
  inputs = File.read(ARGV[0])
  puts inputs
  buttons = preprocess(inputs.split(' ').map { _1.strip.delete('[]') })
  # puts "number of 3 button presses combination: #{buttons.repeated_permutation(3).count}"
  Node.new(0, buttons, 3)
  # puts "Known nodes: "
  # pp $known_nodes
  puts "Sum is #{$known_nodes.keys.sum { _1.to_i }}"

else
  'Give input file'
end
