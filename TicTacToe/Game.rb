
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



def is_winner?(board,player)
  winning_combinations = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8],   # rows
  [0, 3, 6], [1, 4, 7], [2, 5, 8],   # columns
  [0, 4, 8], [2, 4, 6]               # diagonals
]

winning_combinations.each do |combination|
  if board[combination[0]]==player.symbol && board[combination[1]]==player.symbol && board[combination[2]]==player.symbol
    puts "#{player.name} won"
    show(board)
    return true
  end
end
false
end

def validate_input(board, input)
  number = Integer(input, 10, exception: false)

  return -1 unless number&.between?(1, 9)
  return -1 unless board[number - 1] == " "

  number - 1
end

active_player = 1

until active_player==10 do
  puts "Choose a position from 1 to 9"
  input = gets.chomp
  choice = validate_input(board,input)
  if choice !=-1
  if active_player.odd?
    board[choice]=player1.symbol
    if is_winner?(board,player1)
      break
    end
  else
    board[choice]=player2.symbol
    if is_winner?(board,player2)
      break
    end
  end

  active_player+=1
  if active_player==10
    puts "Drawn"
  end
  show(board)
  else
    puts "Invalid input"
  end
end
