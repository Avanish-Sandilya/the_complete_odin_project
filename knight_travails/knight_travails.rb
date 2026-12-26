NIGHT_MOVES=[[1,2],[1,-2],[-1,-2],[-1,2],[2,1],[2,-1],[-2,-1],[-2,1]]


def all_possible_moves(square)
  row,col=square

  NIGHT_MOVES.map{|dr,dc| [row+dr,col+dc]}
  .select{|r,c| r.between?(0,7) && c.between(0,7)}

end

