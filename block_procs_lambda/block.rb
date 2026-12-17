# def logger
#   yield
#   yield
# end

# logger do 
#   puts [1,2,3]
# end

# def love_language
#   yield('Ruby')
#   yield('Rails')
# end

# love_language do |lang|
#   puts "I love #{lang}"
# end

# my_lambda = lambda do |name,class_studying_in|
#   puts "#{name} studies in #{class_studying_in}"
# end

# line = my_lambda.call("Tim",6)

# puts line


# nested_array = [[1, 2], [3, 4], [5, 6]]

# selected_array = nested_array.select do |a,b|
#   a+b>10
# end

# puts selected_array

# def explicit_block(&block)
#   block.call(1)
#   block.call(2)
#   block.call(3)
# end

# explicit_block do |number|
#   puts number*10
# end

