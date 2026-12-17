def process_numbers(arr,&block)
  raise ArgumentError, "Block not provided" unless block.nil?
  sol_arr=[]
  arr.each do |number|
    sol_arr.push(block.call(number))
  end
  sol_arr
end

# num=process_numbers([1, 2, 3, 4, 5]) do |number|
#   number * 2
# end

# square=process_numbers([1, 2, 3, 4, 5]) do |number|
#   number ** 2
# end

to_string = process_numbers([10, 20, 30]) do |number|
  "Number: #{number}"
end

print to_string


