
require_relative 'board'
require_relative 'game'
require_relative 'player'
require_relative 'win_checker'

def display_board(grid)
  puts
  grid.each do |row|
    puts "| " + row.join(" | ") + " |"
  end
  puts "  0   1   2   3   4   5   6"
  puts
end

board = Board.new

puts "Welcome to Connect Four!"

puts "Player 1, enter your name:"
player1_name = gets.chomp

puts "Enter your symbol:"
player1_symbol = gets.chomp

puts "Player 2, enter your name:"
player2_name = gets.chomp

puts "Enter your symbol:"
player2_symbol = gets.chomp

player1 = Player.new(player1_name, player1_symbol)
player2 = Player.new(player2_name, player2_symbol)

game = Game.new(board, player1, player2)

game_on = true

display_board(board.grid)

while game_on

  column_number = game.get_player_choice

  # Invalid input: ask the same player again
  next if column_number.nil?

  move_result = game.validate_move_place_piece(column_number)

  # Invalid move: don't switch players
  if move_result.is_a?(String)
    puts move_result
    next
  end

  display_board(board.grid)

  if game.game_won?
    puts "#{game.current_player.name} wins!"
    game_on = false

  elsif game.game_draw?
    puts "It's a draw!"
    game_on = false

  else
    game.switch_player
  end

end

puts "Game over!"
