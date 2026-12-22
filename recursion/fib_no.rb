def fib_no(n)
  return 0 if n==0
  return 1 if n==1

  fib_no(n-1)+fib_no(n-2)

end

puts fib_no(10)