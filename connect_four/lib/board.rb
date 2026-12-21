
class Board
  attr_reader :grid

  def initialize
    @grid = Array.new(6) { Array.new(7, " ") }
  end

  def drop_piece(column_number, symbol)
    return "Invalid column" unless (0..6).include?(column_number)

    grid.each_with_index.reverse_each do |row, index|
      if row[column_number] == " "
        row[column_number] = symbol
        return index
      end
    end

    "Column full"
  end
end
