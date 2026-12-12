
class Animal
  def speak
    "Hello"
  end
end



class GoodDog <Animal
  attr_accessor :name, :weight, :height

  def initialize n,h,w
    @name=n
    @weight=w
    @height=h
  end

  def speak
    "#{name} says arf!"
  end

  def change_info n,h,w
    self.name = n
    self.height=h
    self.weight=w
  end

  def info
    "#{self.name} weighs #{self.weight} kg and is #{self.height} cm tall"
  end

  def self.what_am_i
    "I am a GoodDog class"
  end

end

sparky = GoodDog.new("Sparky","50","25")
puts sparky.info
puts GoodDog.what_am_i