# frozen_string_literal: true

require_relative 'node'

class BinarySearchTree
  attr_accessor :root

  def initialize(arr)
    sorted_arr = arr.sort.uniq
    @root = build_tree(sorted_arr)
  end

  def build_tree(array)
    return nil if array.empty?

    mid = array.length / 2

    node = Node.new(array[mid])

    node.left = build_tree(array[0...mid])
    node.right = build_tree(array[(mid + 1)..])

    node
  end

  def include?(value)
    queue = [@root]
    return false if @root.nil?

    until queue.empty?
      node = queue.shift

      return true if node.value == value

      queue.push(node.left) unless node.left.nil?
      queue.push(node.right) unless node.right.nil?

    end
    false
  end

  def insert(value)
    current = @root
    new_node = Node.new(value)
    if current.nil?
      @root = new_node
      return true
    end
    while current
      if value < current.value
        if current.left.nil?
          current.left = new_node
          return true
        else
          current = current.left
        end
      elsif value > current.value
        if current.right.nil?
          current.right = new_node
          return true
        else
          current = current.right
        end
      else
        return false
      end
    end
  end

  def delete(value)
    arr = return_array(@root)
    new_arr = arr.reject { |val| val == value }
    @root = build_tree(new_arr)
  end

  def level_order(&block)
    return enum_for(:level_order) if block.nil?
    return self if @root.nil?

    queue = [@root]

    until queue.empty?
      current = queue.shift
      block.call(current.value)
      queue.push(current.left) unless current.left.nil?
      queue.push(current.right) unless current.right.nil?
    end
    self
  end

  def inorder(&block)
    return enum_for(:inorder) if block.nil?

    inorder_recursive(@root, &block)
    self
  end

  def preorder(&block)
    return enum_for(:preorder) if block.nil?

    preorder_recursive(@root, &block)
    self
  end

  def postorder(&block)
    return enum_for(:postorder) if block.nil?

    postorder_recursive(@root, &block)
    self
  end

  def height(value)
    node = search_node(value)
    return nil if node.nil?

    height_recursive(node)
  end

  def depth(value)
    node = search_node(value)
    return nil if node.nil?

    current = @root
    depth = 0

    while current
      return depth if current == node

      current = if node.value < current.value
                  current.left
                else
                  current.right
                end
      depth += 1
    end
    nil
  end

  def rebalance
    sol_arr = return_array(@root)
    @root = build_tree(sol_arr)
  end

  def balanced?
    balanced_recursive?(@root)
  end

  private

  def height_recursive(node)
    return -1 if node.nil?

    left_height = height_recursive(node.left)
    right_height = height_recursive(node.right)

    1 + [left_height, right_height].max
  end

  def return_array(node)
    return [] if node.nil?

    arr = [node]
    sol = []

    until arr.empty?
      current = arr.shift
      sol.push(current.value)
      arr.push(current.left) unless current.left.nil?
      arr.push(current.right) unless current.right.nil?
    end
    sol.sort
  end

  def inorder_recursive(node, &block)
    return if node.nil?

    inorder_recursive(node.left, &block)
    block.call(node.value)
    inorder_recursive(node.right, &block)
  end

  def preorder_recursive(node, &block)
    return if node.nil?

    block.call(node.value)
    preorder_recursive(node.left, &block)
    preorder_recursive(node.right, &block)
  end

  def postorder_recursive(node, &block)
    return if node.nil?

    postorder_recursive(node.left, &block)
    postorder_recursive(node.right, &block)
    block.call(node.value)
  end

  def search_node(value)
    queue = [@root]

    until queue.empty?
      current = queue.shift
      return current if current.value == value

      queue.push(current.left) unless current.left.nil?
      queue.push(current.right) unless current.right.nil?

    end
    nil
  end

  def balanced_recursive?(node)
    return true if node.nil?

    left_height = height_recursive(node.left)
    right_height = height_recursive(node.right)

    return false if (left_height - right_height).abs > 1

    balanced_recursive?(node.left) && balanced_recursive?(node.right)
  end
end
