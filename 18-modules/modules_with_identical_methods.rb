# similar to a computer directory, where you can't have files with the same name in a directory, but you can have file with the same name in different directory; the same thing applies to modules

module Square
  def self.area(side)
    side * side
  end  
end

module Rectangle
  def self.area(length, width)
    length * width
  end
end

puts Square.area(10)
puts Rectangle.area(10, 5)
