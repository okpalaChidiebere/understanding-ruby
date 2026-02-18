#
#                           BasicObject
#                                |
#                             Object
#                                |
#                            Exception (defines the message method and others)
#                                |
#          StandardError | Syntax Error | NoMemoryError |
#              |   |
#              |   |
#              /    \
#   ArgumentError   TypeError
#

# your custom class must inherit from StandardError for the recuse to catch it
class OvenIsOffError < StandardError
end

class Oven
  attr_accessor :state

  def initialize
    @state = "off"
  end

  def turn_on
    self.state = "on"
  end

  def bake(item)
    # instead of `raise, "Please turn the oven on first!" if state == "off"` we attach it to our custom error. If we didn't attach it ruby will attach it to the RuntimeTypeError class by default
    raise OvenIsOffError, "Please turn the oven on first!" if state == "off"  
    puts "Baking #{item}"
  end
end

oven = Oven.new

begin
  oven.bake("Pepperoni Pizza")
rescue OvenIsOffError => e
  puts e.message
  puts "I'll turn the oven on for you and try again"
  oven.turn_on
  retry
end