class Board
  attr_reader :grid

  def initialize
    @grid = Array.new(6){Array.new(7," ")}
  end

  def drop_piece(column_number,symbol)

    grid.each_with_index.reverse_each do |row,index|
      if index==0 && row[column_number]!=" "
        return "Column full"
      end
      if row[column_number]==" "
        row[column_number]=symbol
        return index
      end
    end
  end

end