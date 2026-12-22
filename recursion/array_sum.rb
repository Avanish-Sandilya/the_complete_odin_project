def array_sum(arr)
  return 0 if arr==[]
  arr.last+array_sum(arr[0...-1])
end

puts array_sum([1,2,3])