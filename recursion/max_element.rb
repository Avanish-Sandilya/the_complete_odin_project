def max_element(arr,max=nil)
  return max if arr.empty?
  if max.nil? || arr[0]>max
    max=arr[0]
  end
  max_element(arr[1..],max)
end

puts max_element([2,55,4,7,99])