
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

puts "Choose a position from 1 to 9"
choice = gets.chomp.to_i - 1
board[choice]=player1.symbol
show(board)