def fib_series(num)
  return 0 if num==0
  return 1 if num==1

  fib_series(num-1)+fib_series(num-2)
end


def print_fib(n)
  (0..n).each do |i|
    print "#{fib_series(i)} "
  end
  puts
end

print_fib(10)