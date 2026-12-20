class WinChecker

  DIAGONAL_UP_RIGHT = [
  [0, 8, 16, 24],   [1, 9, 17, 25],   [2, 10, 18, 26],  [3, 11, 19, 27],
  [7, 15, 23, 31],  [8, 16, 24, 32],  [9, 17, 25, 33],  [10, 18, 26, 34],
  [14, 22, 30, 38], [15, 23, 31, 39], [16, 24, 32, 40], [17, 25, 33, 41]
].freeze

DIAGONAL_UP_LEFT = [
  [3, 9, 15, 21],   [4, 10, 16, 22],  [5, 11, 17, 23],  [6, 12, 18, 24],
  [10, 16, 22, 28], [11, 17, 23, 29], [12, 18, 24, 30], [13, 19, 25, 31],
  [17, 23, 29, 35], [18, 24, 30, 36], [19, 25, 31, 37], [20, 26, 32, 38]
].freeze

  def self.check_win(board,symbol)
    horizontal_win_check(board,symbol)||vertical_win_check(board,symbol)||diagonal_win_check(board,symbol)
  end

  def self.horizontal_win_check(board,symbol)
    board.each do |row|
      row.each_cons(4) do |group|
        if group.all?{|cell| cell==symbol}
          return true
        end
      end
    end
    false
  end

  def self.vertical_win_check(board,symbol)
    sol_arr=board.flatten
    sol_arr.each_with_index do |_num,index|
      next if index>20
        if sol_arr[index]==symbol && sol_arr[index+7]==symbol && sol_arr[index+14]==symbol && sol_arr[index+21]==symbol
          return true
        end
    end
    false
  end

  def self.diagonal_win_check(board,symbol)
    cells=board.flatten
    (DIAGONAL_UP_RIGHT + DIAGONAL_UP_LEFT).any? do |combo|
    combo.all? { |index| cells[index] == symbol }
  end
  end

  def board_full?(board)
    cells=board.flatten
    cells.none?{|cell| cell==" "}
  end

  private_class_method :horizontal_win_check, :vertical_win_check, :diagonal_win_check

end