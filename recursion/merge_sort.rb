def merge(left,right)
  result=[]

  until left.empty? || right.empty?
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

  left=array[0...middle]
  right=array[middle..]

  sorted_left=merge_sort(left)
  sorted_right=merge_sort(right)

  merge(sorted_left,sorted_right)

end

arr = merge_sort([22, 11, 44, 32, 98, 6, 2])
p arr