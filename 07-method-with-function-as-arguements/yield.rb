# `yield` keyword is used to call the block that is passed to the method. It allows you to execute the block of code that is provided as an argument to the method. 
# When you call yield in a method, it will execute the block of code that is passed to the method and it will return the value of the block. 
# You can also pass arguments to the block when you call yield, and those arguments will be available in the block as parameters.

def pass_control
  puts "This is the method before yielding control to the block."
  yield
  puts "This is the method after yielding control to the block."
end

=begin
The method prints

This is the method before yielding control to the block.
This is the block of code that is being executed when control is yielded to it.
This is the method after yielding control to the block.

=end
pass_control do
  puts "This is the block of code that is being executed when control is yielded to it."
end

# you can call yield multiple times in a method to execute the block of code multiple times. Each time you call yield, it will execute the block of code that is passed to the method and it will return the value of the block.
def pass_control_multiple_times
  puts "This is the method before yielding control to the block."
  yield
  puts "This is the method after yielding control to the block."
  yield
  puts "This is the method after yielding control to the block again."
end

=begin
The method prints

This is the method before yielding control to the block.
This is the block of code that is being executed when control is yielded to it.
This is the method after yielding control to the block.
This is the block of code that is being executed when control is yielded to it.
This is the method after yielding control to the block again.
=end
pass_control_multiple_times do
  puts "This is the block of code that is being executed when control is yielded to it."
end

# blocks implicitly return the value of the last expression evaluated in the block. So when you call yield, it will execute the block of code and return the value of the last expression evaluated in the block. You can use this feature to create methods that can take blocks that return values and use those values in the method.
def pass_control_with_return_value
  puts "This is the method before yielding control to the block."
  result = yield
  puts "The block returned the value: #{result}"
  puts "This is the method after yielding control to the block."
end

=begin
The method prints

This is the method before yielding control to the block.
The block returned the value: 42
This is the method after yielding control to the block.
=end
pass_control_with_return_value do
  puts "This is the block of code that is being executed when control is yielded to it."
  42 # this is the last expression evaluated in the block, so this is the value that will be returned by the block when yield is called in the method.
end 

# be careful how you use return statements in blocks. If you use a return statement in a block, it will return from the method that is calling the block, not just from the block itself. So if you use a return statement in a block, it will exit the entire method and return the value specified in the return statement, instead of just returning from the block and continuing to execute the rest of the method. This can lead to unexpected behavior if you are not careful when using return statements in blocks.
def pass_control_with_return_statement
  puts "This is the method before yielding control to the block."
  yield
  puts "This is the method after yielding control to the block."
end

=begin
The method prints

This is the method before yielding control to the block.
This is the block of code that is being executed when control is yielded to it.
=end
pass_control_with_return_statement do
  puts "This is the block of code that is being executed when control is yielded to it."
  return # this will return from the entire method, not just from the block, so the line after yield in the method will not be executed.
end

# block_given? method is used to check if a block is given to the method. This method returns true if a block is given to the method and false if no block is given to the method. This can be useful if you want to provide a default behavior for the method when no block is given, or if you want to raise an error when a block is expected but not provided.
# this is useful if you want to provide a default behavior for the method when no block is given, or if you want to raise an error when a block is expected but not provided. You can use the block_given? method to check if a block is given to the method and then provide a default behavior or raise an error accordingly.
def pass_control_with_block_check
  if block_given?
    puts "This is the method before yielding control to the block."
    yield
    puts "This is the method after yielding control to the block."
  else
    puts "No block was given to the method."
  end
end

=begin
The method prints

This is the method before yielding control to the block.
This is the block of code that is being executed when control is yielded to it.
This is the method after yielding control to the block.
=end
pass_control_with_block_check do
  puts "This is the block of code that is being executed when control is yielded to it."
end

=begin
The method prints

No block was given to the method.
=end
pass_control_with_block_check # no block is given to the method, so it will print "No block was given to the method."


# you can pass arguments to the block when you call yield, and those arguments will be available in the block as parameters. This allows you to create more flexible methods that can take blocks that accept arguments and use those arguments in the block.
def pass_control_with_arguments
  puts "This is the method before yielding control to the block."
  yield("Hello", "World") # passing arguments to the block when calling yield. These values can be dynamic and can be calculated or retrieved from somewhere else in the method, but for simplicity we are just passing in two string literals as arguments to the block.
  puts "This is the method after yielding control to the block."
end

=begin
The method prints

This is the method before yielding control to the block.
The block received the arguments: Hello and World
This is the method after yielding control to the block.
=end
pass_control_with_arguments do |greeting, noun| # accepting the arguments in the block as parameters
  puts "The block received the arguments: #{greeting} and #{noun}"
end

def number_evaluation num1, num2, num3
    yield(num1, num2, num3)
end

result = number_evaluation(10, 20, 30) do |a, b, c| a + b + c end
puts result # 60. The block takes the three numbers passed to it as arguments and returns their sum, which is then printed by the puts statement.


def custom_each(array)
=begin
another way to do this is to use the while loop to iterate over the array by index and yield each element to the block. This is a more traditional way to implement the each method, but using the times method is more concise and idiomatic in Ruby.

index = 0
while index < array.length
  yield(array[index])
  index += 1
end

=end
    array.length.times do |index|
        yield(array[index])
    end
end

# This will print 2, 4, 6, 8, 10. The custom_each method takes an array as an argument and uses the times method to iterate over the array by index. For each index, it yields the element at that index to the block. The block takes the number passed to it as an argument and prints the result of multiplying that number by 2. So the custom_each method allows us to create our own version of the each method that can take a block and execute it for each element in the array, just like the built-in each method does.
custom_each([1, 2, 3, 4, 5]) do |num|
    puts num * 2
end


# custom_map([1, 2, 3]) { |number| number * 3 }            => [3, 6, 9]
# custom_map(["Hello", "Goodbye"]) { |text| text.length }  => [5, 7]
# custom_map([]) { |text| text.length }                    => []
def custom_map(array)
    final = []
    array.length.times do |index|
     if block_given?
         final[index] = yield(array[index]) 
     end
    end
    final
end