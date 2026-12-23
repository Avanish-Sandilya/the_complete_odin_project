def linear_search(arr,target)
  arr.each do |element|
    if element==target
      return true
    end
  end
  return false
end


arr = [2,6,4,8,11,45]

puts linear_search(arr,22)