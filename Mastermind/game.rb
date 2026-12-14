require_relative 'code_maker'
require_relative 'code_evaluator'

number_of_attempts = 12

code = CodeMaker.new
while number_of_attempts.positive?
  puts 'Enter 4 letters each representing the first letter of color'
  choice = gets.chomp.upcase.chars
  puts CodeEvaluator.evaluate_code(code.code_array, choice)
  if code.code_array == choice
    puts 'Congratulations! you cracked the code'
    break
  end
  number_of_attempts -= 1
  if number_of_attempts.zero?
    puts "All attempts exhausted the code was #{code.code_array}"
  else
    puts "#{number_of_attempts} remaining"
  end
end
