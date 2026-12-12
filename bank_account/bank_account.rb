class InsufficientFundError<StandardError
end

class BankAccount
  
  attr_reader :owner, :balance

  def initialize(owner, balance=0)
    @owner=owner
    @balance=balance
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

  private
  def validate_amount(amount, action)
    raise ArgumentError, "The #{action} amount must be positive" unless amount.positive?
  end

end

my_account = BankAccount.new("Bhanu",2000)
my_account.withdraw(100)
my_account.withdraw(11)
my_account.deposit(10)
puts my_account.balance