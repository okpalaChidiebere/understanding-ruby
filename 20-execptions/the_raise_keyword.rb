# we use the `raise` keyword manually trigger an error in our program. It is similar to the `throw` keyword in javascript

class Oven
  attr_accessor :state

  def initialize
    @state = "off"
  end

  def turn_on
    self.state = "on"
  end

  def bake(item)
    raise "Please turn the oven on first!" if state == "off"   # this will throw a RuntimeError type because it is not a custom error class
    puts "Baking #{item}"
  end
end

oven = Oven.new
oven.turn_on
oven.bake("Pepperoni Pizza")