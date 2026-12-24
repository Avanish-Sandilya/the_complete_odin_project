require_relative "linked_list"

list = LinkedList.new

list.append(40)
list.append(50)
list.append(60)

puts list.to_s