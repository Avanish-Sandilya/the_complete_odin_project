
require_relative "player"

board = Array.new(9," ")

def show(board)
  puts "#{board[0]}  | #{board[1]}  | #{board[2]}"
  puts "---+----+---"
  puts "#{board[3]}  | #{board[4]}  | #{board[5]}"
  puts "---+----+---"
  puts "#{board[6]}  | #{board[7]}  | #{board[8]}"
end

show(board)

player1 = Player.new("A","X")
player2 = Player.new("B","O")



def is_winner?(board,symbol)
  winning_combinations = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8],   # rows
  [0, 3, 6], [1, 4, 7], [2, 5, 8],   # columns
  [0, 4, 8], [2, 4, 6]               # diagonals
]

winning_combinations.each do |combination|
  if board[combination[0]]==symbol && board[combination[1]]==symbol && board[combination[2]]==symbol
    return true
  end
end
false
end

active_player = 1

until active_player==10 do
  puts "Choose a position from 1 to 9"
  choice = gets.chomp.to_i - 1
  if active_player.odd?
    board[choice]=player1.symbol
    if is_winner?(board,player1.symbol)
      puts "#{player1.name} won"
      show(board)
      break
    end
  else
    board[choice]=player2.symbol
    if is_winner?(board,player2.symbol)
      puts "#{player2.name} won"
      show(board)
      break
    end
  end
  active_player+=1
  if active_player==10
    puts "Drawn"
  end
  show(board)
end
