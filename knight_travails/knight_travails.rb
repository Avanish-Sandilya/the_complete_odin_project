KNIGHT_MOVES=[[1,2],[-1,2],[-1,-2],[1,-2],
[2,1],[-2,1],[-2,-1],[2,-1]]


def possible_moves(start_square)
  row,col=start_square

  KNIGHT_MOVES.map{|dr,dc| [row+dr,col+dc]}
  .select{|r,c| r.between?(0,7) && c.between?(0,7)}

end

def path(start_square,end_square)
    return [] if start_square==end_square

    parent_tracker = {}

    queue=[start_square]

    visited = [start_square]

    until queue.empty?
        current=queue.shift
        moves = possible_moves(current)
        moves.each do |move|
          next if visited.include?(move)
          visited.push(move)
          parent_tracker[move]=current
          queue.push(move)
          if move==end_square
            path=[]
            current=end_square
            until current==start_square
              path.push(current)
              current=parent_tracker[current]
            end
            path.push(start_square)
            return path.reverse
          end
        end
      
    end

end

print path([1,1],[0,0])