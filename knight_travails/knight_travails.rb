# frozen_string_literal: true

KNIGHT_MOVES = [[1, 2], [-1, 2], [-1, -2], [1, -2], [2, 1], [2, -1], [-2, -1], [-2, 1]].freeze

def possible_moves(square)
  row, col = square

  KNIGHT_MOVES.map { |dr, dc| [dr + row, dc + col] }
              .select { |row, column| row.between?(0, 7) && column.between?(0, 7) }
end

def path(start_square, end_square)
  return [start_square, end_square] if start_square == end_square

  parent_tracker = {}
  queue = [start_square]
  visited = [start_square]

  until queue.empty?
    current = queue.shift
    moves = possible_moves(current)
    moves.each do |move|
      next if visited.include?(move)

      visited.push(move)
      queue.push(move)
      parent_tracker[move] = current
      next unless move == end_square

      path = []
      current = end_square
      while current != start_square
        path.push(current)
        current = parent_tracker[current]
      end
      path.push(start_square)
      return path.reverse
    end
  end
end

p path([0, 0], [3, 7])
