# File.open("notes.txt", "w") do |file|
#   file.write("Learn Ruby\n")
#   file.write("Learn Ruby on Rails\n")
#   file.write("Learn React\n")
# end

# File.open("notes.txt","a") do |file|
#   file.write("Learn Java\n")
# end

# File.open("notes.txt","r") do |file|
#   puts file.read
# end

counter=0

File.foreach("notes.txt") do |line|
  puts line
  counter+=1
end

puts "Total number of lines: #{counter}"