require_relative 'tree'

tree = Tree.new([1,5,8,4,9])

def preOrder(root)
  return if root.nil?

  puts root.value
  preOrder(root.left)
  preOrder(root.right)

end

#preOrder(tree.root)

def inOrder(root)
  return if root.nil?

  inOrder(root.left)
  puts root.value
  inOrder(root.right)

end

#inOrder(tree.root)

def postOrder(root)
  return if root.nil?

  postOrder(root.left)
  postOrder(root.right)
  puts root.value

end

#postOrder(tree.root)


def bfs(root)
  return if root.nil?

  queue=[root]

  until queue.empty?
    node = queue.shift

    puts node.value

    queue.push(node.left) unless node.left.nil?
    queue.push(node.right) unless node.right.nil?
  end
end

bfs(tree.root)