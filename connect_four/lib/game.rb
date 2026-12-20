require 'board'
require 'player'
require 'win_checker'

class Game
  
  attr_reader :board,:player1,:player2,:current_player

  def initialize(board,player1,player2)
    @board=board
    @player1=player1
    @player2=player2
    @current_player=player1
  end

  def switch_player
  if @current_player == player1
    @current_player = player2
  else
    @current_player = player1
  end
  end

  def get_player_choice
    puts "Choose coulumn number #{@current_player.name}"
    player_choice = gets.chomp.to_i
    player_choice
  end

  def validate_move_place_piece(choice)
    board.drop_piece(choice,current_player.symbol)
  end


end