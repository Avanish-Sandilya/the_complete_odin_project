def merge(left,right)
  result=[]

  until left.empty?||right.empty?
    if left[0]<=right[0]
      result.push(left.shift)
    else
      result.push(right.shift)
    end
  end
  result+left+right
end

def merge_sort(array)
  return array if array.length<=1

  middle = array.length/2

  left = array[0...middle]
  right = array[middle..]

  sorted_left=merge_sort(left)
  sorted_right=merge_sort(right)

  merge(sorted_left,sorted_right)

end

def binary_search(sorted_arr,target)
  low=0
  high=sorted_arr.length-1

  while low<=high
    mid = (low+high)/2

    if sorted_arr[mid]==target
      return "Element found at index #{mid}"
    elsif sorted_arr[mid]<target
      low = mid+1
    else
      high = mid-1
    end

  end
  "Element not found"
end

sorted_arr=merge_sort([2,1,5,4,8,6])
puts sorted_arr
puts binary_search(sorted_arr,5)