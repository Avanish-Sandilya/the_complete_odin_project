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

  def insert(value)
    current=@root
    new_node = Node.new(value)
    if current ==nil
      @root=new_node
      return true
    end
    while current
      if value<current.value
        if current.left==nil
          current.left=new_node
          return true
        else
          current=current.left
        end
      elsif value>current.value
        if current.right==nil
          current.right=new_node
          return true
        else
          current=current.right
        end
      else
        return false
      end
    end

  end

end