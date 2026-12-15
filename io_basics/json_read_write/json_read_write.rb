require "json"

user = {
  name: "Avanish",
  age: 25,
  skills: ["Ruby", "Java", "JavaScript"]
}

# File.open("user.json","w") do |file|
#   file.write(JSON.pretty_generate(user))
# end
# 

File.open("user.json","r") do |file|
  
  user = JSON.parse(File.read(file),symbolize_names:true)
end

puts user[:name]
puts user[:skills]
