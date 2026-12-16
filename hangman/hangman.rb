require 'json'

SAVED_FILE = 'saved_game.json'.freeze

WORDS = %w[
  elephant giraffe kangaroo penguin dolphin
  volcano mountain island desert glacier
  guitar trumpet violin whistle blanket
  lantern compass backpack umbrella keyboard
  pumpkin avocado biscuit journey mystery
].freeze

def save_game(secret_word_array, lives_remaining, guess_array, guessed_array)
  save_data = {
    word: secret_word_array,
    lives: lives_remaining,
    guess: guess_array,
    guessed: guessed_array
  }

  File.open('saved_game.json', 'w') do |file|
    file.write(JSON.pretty_generate(save_data))
  end
end

def load_game
  File.open(SAVED_FILE, 'r') do |file|
    JSON.parse(file.read, symbolize_names: true)
  end
end

load_saved = false

if File.exist?(SAVED_FILE)
  puts 'Load saved game ? (y/n)'
  choice = gets.chomp.downcase
  load_saved = true if choice == 'y'
end

if load_saved
  previous_game = load_game
  word_arr = previous_game[:word]
  secret_word = word_arr.join
  lives = previous_game[:lives]
  guess_array = previous_game[:guess]
  guessed_array = previous_game[:guessed]
  puts "remaining lives: #{lives}"
else
  secret_word = WORDS.sample
  word_arr = secret_word.chars
  guess_array = []
  guessed_array = []
  puts secret_word
  word_arr.length.times do
    guess_array.push('_')
  end
  lives = 6
end

guess_array.each { |letter| print "#{letter} " }
puts
puts

while guess_array.include?('_')
  puts 'Guess a letter'
  letter = gets.chomp
  if letter == 'save'
    save_game(word_arr, lives, guess_array, guessed_array)
    puts 'Game saved'
    break
  end
  if guessed_array.include?(letter)
    puts 'Letter already guessed'
    next
  end
  guessed_array.push(letter)
  word_arr.each_with_index do |arr_letter, index|
    guess_array[index] = letter if letter == arr_letter
  end
  lives -= 1 unless word_arr.include?(letter)
  guess_array.each { |letter| print "#{letter} " }
  unless guess_array.include?('_')
    puts
    puts 'You got it'
    break
  end
  puts
  puts "remaining lives: #{lives}"
  next unless lives.zero?

  puts "You lose, all lives over, the word was #{secret_word}"
  break

end

game_finished = lives.zero? || !guess_array.include?('_')
File.delete(SAVED_FILE) if game_finished && File.exist?(SAVED_FILE)
