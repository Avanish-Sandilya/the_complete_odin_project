# def counter(n)
#   if n<=0
#     return
#   end
#   puts n
#   counter(n-1)
# end

# counter(5)

def to_power(n,m)
  if m==0
    return 1
  end
  n*to_power(n,m-1)
end

puts to_power(3,4)

