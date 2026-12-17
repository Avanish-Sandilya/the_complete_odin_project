def custom_filter(arr,&block)

  if block.nil?
    raise ArgumentError, "Block not provided"
  end

  sol_arr=[]

  arr.each do |number|
    if block.call(number)
      sol_arr.push(number)
    end
  end
  sol_arr
end

nums_greater_than_10 = custom_filter([5, 12, 8, 20, 3, 15]) do |number|
  number > 10
end

print nums_greater_than_10