# A mixin describes a module that we inject into a class to add
# additional behavior. It's a way to share functionality
# between classes without declaring a superclass/subclass hierarchy.

# sometime having to go the route of superclass can get confusing, so mixins can help

# you can mix in as many as you want but you can only inherit from one super class

# Enumerable module - enables "iteration" for our object
# Enumerable - adjective - able to be counted by one-to-one 
# Automatically defines methods like map, select, reject, any?, and more
#
# 1) Mix in the Enumerable module with the include keyword
# 2) Define an 'each' method

puts Enumerable.class # prints: Module

class Refrigerator
  include Enumerable

  attr_reader :snacks, :drinks

  def initialize(snacks:, drinks:)
    @snacks = snacks
    @drinks = drinks
  end

  def items
    snacks + drinks
  end

  # custom each method. Remember the `yield` keyword allows us to execute a block (callback) passed in as argument. and we passed the item param as argument to the callback invoked
  # You must define a foundational helper method of each in the Enumerable for that is required by other methods in the Enumerable module for the mixins to work
  def each
    items.each { |item| yield item }
  end
end

fridge = Refrigerator.new(
  snacks: ["Doritos", "Jolly Ranchers", "Ben & Jerry's Ice Cream"],
  drinks: ["Pepsi", "Coke", "Gatorade"]
)

# fridge.each { |item| puts "#{item} is delicious" }
# p fridge.sort
# p fridge.any? { |item| item.length > 10 }
# p fridge.all? { |item| item.length < 25 }
# p fridge.map { |item| item.upcase }
# p fridge.select { |item| item.downcase.include?("j") }
p fridge.reject { |item| item.upcase.include?("B") }

# mixins made our life easier because we did have to implement the any?, all?, map, ...and other functionalities ourself like we had to do for `each` method, including the Enumerable module made our life easier! It basically copied all the code grouped into that Module into our class
