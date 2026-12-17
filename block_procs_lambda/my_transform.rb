def my_transform(arr,&block)
  raise ArgumentError, "no block provided" if block.nil?

  sol_arr=[]

  arr.each do |element|
    result = block.call(element)
    if result
      sol_arr.push(result)
    end
  end
  sol_arr
end

numbers = [1, 2, 3, 4, 5, 6]

# result = my_transform(numbers) do |number|
#   number.even? ? number * 10 : false
# end

words = ["ruby", "rails", "javascript", "go"]

result = my_transform(words) do |word|
  word.length > 3 ? word.upcase : false
end

p result
