require_relative 'node'

class LinkedList
  def initialize
    @head= nil
    @tail=nil
  end

  def append(value)
    node=Node.new(value)

    if @head.nil?
      @head=node
      @tail=node
    else
      @tail.next_node=node
      @tail=node
    end
  end

  def prepend(value)
    node = Node.new(value)

    if @head.nil?
      @head=node
      @tail=node
    else
      node.next_node=@head
      @head=node
    end
  end

  def size
    count =0
    current=@head

    until current.nil?
      count+=1
      current=current.next_node
    end
    count
  end

  def head
    @head
  end

  def tail
    @tail
  end

  def at(index)
    return nil if index<0
    count =0
    current =@head
    until current.nil?
      return current if count==index

      current = current.next_node
      count+=1
    end
    nil
  end

  def shift
    return nil if head.nil?
    head_value=@head
    
    @head = @head.next_node
    @tail = nil if @head.nil?

    head_value

  end

  def pop
    return nil if @head.nil?

    if @head==@tail
      node = @head
      @head=nil
      @tail=nil
      return node.value
    end

    current = @head

    while current.next_node !=@tail
      current = current.next_node
    end

    node = @tail
    current.next_node=nil
    @tail=current

    node.value
  end

  def contains?(value)
    return false if head.nil?
    current = @head

    until current.nil?
      return true if current.value==value
      current=current.next_node
    end
    false
  end

  def index(value)
    current = @head
    count = 0

    until current.nil?
      return count if value==current.value

      current=current.next_node
      count+=1
    end
    nil
  end

  def to_s
    current = @head
    result=""

    until current.nil?
      result+= "#{current.value}->"
      current=current.next_node
    end
    result+ "nil"
  end

end