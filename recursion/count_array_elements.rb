def count_array_elements(arr,total=0)
  return total if arr==[]
  return count_array_elements(arr[1..],total+1)
end

puts count_array_elements([1,2,3,4,5])