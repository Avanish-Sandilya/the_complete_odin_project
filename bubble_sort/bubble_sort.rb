def bubble_sort(arr)
n=arr.length

loop do
  swapped = false
  (0...n-1).each do|i|
    if arr[i]>arr[i+1]
      arr[i],arr[i+1]=arr[i+1],arr[i]
      swapped=true
    end
end
n-=1
break unless swapped
  
end
arr
end

puts bubble_sort([5,1,3,7,2,9])