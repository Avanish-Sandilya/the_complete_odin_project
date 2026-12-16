def process(txn, balance)
  case txn
  in { type: 'deposit', amount: Integer => n } if n.positive?
    puts "Deposited #{n}, balance #{balance - n}"
  in { type: 'withdraw', amount: Integer => n } if n > balance
    puts 'Insufficient funds'
  in { type: 'withdraw', amount: Integer => n } if n.positive? && n <= balance
    puts "Withdrew #{n}, balance #{balance - n}"
  in { type: 'balance' }
    puts "Balance is #{balance}"
  else
    puts 'Invalid input'
  end
end

puts process({ type: 'deposit', amount: 500 }, 1000)
puts process({ type: 'withdraw', amount: 5000 }, 1000)
puts process({ type: 'withdraw', amount: 200 }, 1000)
puts process({ type: 'balance' }, 1000)
puts process({ type: 'deposit', amount: -50 }, 1000)
puts process({ type: 'withdraw', amount: 'abc' }, 1000)
