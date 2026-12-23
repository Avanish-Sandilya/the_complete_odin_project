require_relative 'node'

class Tree
  attr_accessor :root

  def initialize(arr)
    sorted_arr=arr.sort.uniq
    @root = build_tree(sorted_arr)
  end

  private

  def build_tree(array)
    return nil if array.empty?

    mid = array.length/2

    root = Node.new(array[mid])

    root.left=build_tree(array[0...mid])
    root.right=build_tree(array[(mid+1)..])

    root

  end

end