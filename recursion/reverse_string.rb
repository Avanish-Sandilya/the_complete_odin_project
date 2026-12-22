def reverse_string(str)
  return "" if str.empty?
  reverse_string(str[1..-1])+str[0]
end

puts reverse_string("Ruby")