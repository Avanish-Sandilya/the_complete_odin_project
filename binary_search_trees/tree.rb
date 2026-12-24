require_relative 'node'

class BinarySearchTree
  
  attr_accessor :root

  def initialize(arr)
    sorted_arr=arr.sort.uniq
    @root=build_tree(sorted_arr)
  end

  def build_tree(array)
    return nil if array.empty?

    mid = array.length/2

    node = Node.new(array[mid])

    node.left=build_tree(array[0...mid])
    node.right=build_tree(array[(mid+1)..])

    node
  end

  def include?(value)
    queue = [@root]
    return false if @root.nil?
    until queue.empty?
      node = queue.shift

      return true if node.value==value

      queue.push(node.left) unless node.left.nil?
      queue.push(node.right) unless node.right.nil?

    end
    false
  end

end