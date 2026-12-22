def sum_of_n(n)
  return 0 if n==0
  n+sum_of_n(n-1)
end

puts sum_of_n(10)