require 'colorize'

class InsufficientFundError<StandardError
end

class BankAccount

  @@count = 0
  
  attr_reader :owner, :balance

  def initialize(owner, balance=0)
    @owner=owner
    @balance=balance
    @@count+=1
  end

  def deposit(amount)
    validate_amount(amount,"deposit")
    @balance+=amount
  end

  def withdraw(amount)
    validate_amount(amount,"withdraw")
    raise InsufficientFundError, "You donot have enough balance. Current balance: Rs#{balance}" unless balance>=amount
    @balance-=amount
  end

  def to_s
    "Account owner: #{owner}\nBalance: #{balance}"
  end

  def total_accounts_created
    @@count
  end

  private
  def validate_amount(amount, action)
    raise ArgumentError, "The #{action} amount must be positive" unless amount.positive?
  end

end

class SavingsAccount < BankAccount

  MIN_BALANCE = 500

  attr_reader :interest_rate

  def initialize(owner,interest_rate,balance=0)
    super(owner,balance)
    @interest_rate = interest_rate
  end

  def add_interest
    interest = balance*interest_rate
    deposit(interest) if interest.positive?
  end

  def withdraw(amount)
    validate_amount(amount,"withdraw")
    if balance-amount<MIN_BALANCE
      raise InsufficientFundError, "The account must have minimum balance of 500"
    end
    super(amount)
  end



end

my_account = BankAccount.new("Bhanu",2000)
new_account = SavingsAccount.new("Ravi",0.05,1000)
my_account.withdraw(100)
my_account.withdraw(11)
my_account.deposit(10)
new_account.deposit(100)
new_account.add_interest
puts new_account.balance
puts my_account.balance
puts my_account.total_accounts_created

puts "Go Green".colorize(:green)