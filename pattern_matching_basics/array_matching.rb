def area(shape)
  case shape
  in [:circle, Integer => n] if n.positive?
    3.14 * n * n
  in [:square, Integer => n] if n.positive?
    n * n
  in [:rectangle, Integer => n, Integer => o] if n.positive? && o.positive?
    n * o
  in [:total, *shapes]
    shapes.sum { |s| area(s) }
  else
    nil
  end
end
p area([:circle, 2])          # 12.56
p area([:square, 3])          # 9
p area([:rectangle, 2, 5])    # 10
p area([:total, [:square, 3], [:rectangle, 2, 5]]) # 19
p area([:total])              # 0
p area([:square, -1])         # nil
p area([:circle, 'big'])      # nil
p area([:triangle, 3, 4])     # nil
