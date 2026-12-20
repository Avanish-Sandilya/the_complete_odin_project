class WinChecker
  def self.check_win(board,symbol)
    horizontal_win_check(board,symbol)
  end

  def horizontal_win_check(board,symbol)
    board.each do |row|
      row.each_cons(4) do |group|
        if group.all?{|cell| cell==symbol}
          return true
        end
      end
    end
    false
  end

  def vertical_win_check(board,symbol)
    sol_arr=board.flatten
    sol_arr.each_with_index do |_num,index|
      next if index>20
        if sol_arr[index]==symbol && sol_arr[index+7]==symbol && sol_arr[index+14]==symbol && sol_arr[index+21]==symbol
          return true
        end
    end
    false
  end

  def diagonal_win_check(board,symbol)
    
  end

  private_class_method :horizontal_win_check, :vertical_win_check, :diagonal_win_check

end