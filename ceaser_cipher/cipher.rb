def cipher(text, shift)
  small_alphabets = ('a'..'z').to_a
  capital_alphabets = ('A'..'Z').to_a
  shifted_text = text.chars.map do |char|
    if char.match?(/[a-z]/)
      position_of_small_char = small_alphabets.index(char)
      small_char_shift = (position_of_small_char + shift) % 26
      small_alphabets[small_char_shift]
    elsif char.match?(/[A-Z]/)
      position_of_capital_char = capital_alphabets.index(char)
      capital_char_shift = (position_of_capital_char + shift) % 26
      capital_alphabets[capital_char_shift]
    else
      char
    end
  end
  shifted_text.join
end

def decipher(text, shift)
  small_alphabets = ('a'..'z').to_a
  capital_alphabets = ('A'..'Z').to_a
  unshifted_text = text.chars.map do |char|
    if char.match?(/[a-z]/)
      small_alphabet_position = small_alphabets.index(char)
      small_alphabet_shift = (small_alphabet_position - shift) % 26
      small_alphabets[small_alphabet_shift]
    elsif char.match?(/[A-Z]/)
      capital_alphabet_position = capital_alphabets.index(char)
      capital_alphabet_shift = (capital_alphabet_position - shift) % 26
      capital_alphabets[capital_alphabet_shift]
    else
      char
    end
  end
  unshifted_text.join
end

puts 'Do you want to cipher or dechipher'

choice = gets.chomp

if choice == 'cipher'
  puts 'Enter text to cipher'
  text = gets.chomp
  puts 'Enter Shift'
  shift = gets.chomp.to_i
  puts cipher(text, shift)
elsif choice == 'decipher'
  puts 'Enter text to decipher'
  text = gets.chomp
  puts 'Enter Shift'
  shift = gets.chomp.to_i
  puts decipher(text, shift)
else
  puts 'Invalid input'
end
