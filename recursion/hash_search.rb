hash = {
  name: "John",
  age: 25,
  city: "London"
}


def contains_value?(hash,target)
  hash.each do |key,value|
    if value==target
      return true
    end
    if value.is_a(Hash)
      if contains_value?(value,target)
        return true
      end
    end
  end
  false
end

puts contains_value?(hash,"London")