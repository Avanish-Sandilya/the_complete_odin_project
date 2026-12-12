class Rectangle
  attr_reader :length, :breadth

  def initialize(length, breadth)
    raise ArgumentError, "Length and breadth must be positive" unless length.positive? && breadth.positive?
    @length = length
    @breadth = breadth
  end

  def to_s
    "The rectangle is #{length} cm long and #{breadth} cm wide"
  end

  def area
    length*breadth
  end

  def perimeter
    2*(length+breadth)
  end

end


class Square < Rectangle
  def initialize(side)
    super(side,side)
  end

  def to_s
    "The side of the square is #{breadth} cm"
  end

end

class Cuboid<Rectangle
  attr_reader :height

  def initialize(length, breadth, height)
    super(length,breadth)
    @height=height
  end

  def volume
    length*breadth*height
  end

  def area
    2*(length*breadth+length*height+breadth*height)
  end

  def to_s
    "The cuboid is #{length} cm long, #{breadth} cm wide and #{height} cm high"
  end

  def perimeter
    raise NotImplementedError, "Perimeter does not apply to cuboid"
  end

end


my_rectangle = Rectangle.new(5,7)
puts my_rectangle
puts my_rectangle.length
puts my_rectangle.area
puts my_rectangle.perimeter

my_Square = Square.new(5)
puts my_Square
puts my_Square.length
puts my_Square.area

my_cuboid = Cuboid.new(5,6,7)
puts my_cuboid.volume
puts my_cuboid.area
puts my_cuboid