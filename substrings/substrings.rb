def substrings(word, dictionary)
  word = word.downcase

  dictionary.reduce(Hash.new(0)) do |result, sub|
    count = word.scan(/(?=#{Regexp.escape(sub.downcase)})/).length
    result[sub] = count if count > 0
    result
  end
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts substrings("below", dictionary)