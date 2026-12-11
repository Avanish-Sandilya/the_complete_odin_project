def palindrome(text)
  straight_text=text.chars.select {|char| char.downcase.match?(/[a-z]/)}
  str = straight_text.join.downcase

  str==str.reverse
end

puts palindrome("jahaj")