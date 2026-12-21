
class Game
  attr_reader :board, :player1, :player2, :current_player

  def initialize(board, player1, player2)
    @board = board
    @player1 = player1
    @player2 = player2
    @current_player = player1
  end

  def switch_player
    @current_player = (@current_player == player1) ? player2 : player1
  end

  def get_player_choice
    puts "Choose column (0-6), #{current_player.name}:"

    input = gets.chomp

    begin
      choice = Integer(input)
    rescue ArgumentError
      puts "Please enter a valid number."
      return nil
    end

    unless (0..6).include?(choice)
      puts "Please choose a column between 0 and 6."
      return nil
    end

    choice
  end

  def validate_move_place_piece(choice)
    board.drop_piece(choice, current_player.symbol)
  end

  def game_won?
    WinChecker.check_win(board.grid, current_player.symbol)
  end

  def game_draw?
    board.grid.flatten.none? { |cell| cell == " " }
  end
end
