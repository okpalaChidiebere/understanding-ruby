# When a developer defines a method that requires you to pass in a procedure, they might expose or pass some variables down to your procedures that they think you might need

# times is a method that takes in a block and executes it a certain number of times. When we call times, we can pass in a block variable that will be set to the current iteration count. This allows us to access the current iteration count within our block.
3.times { |count| puts count} # prints 0, 1, 2. NOTE: we count use any variable name we wanted as long as we know what the value is! 

puts

# The curly braces syntax is used for single line blocks, 
3.times { |c| puts c} # prints 0, 1, 2. This is thesame as line 2


# when we have more than one line of code in our block, we need to use the `do end`` syntax instead of the curly braces syntax.
3.times do |c|
  puts "The current count is #{c}"
  puts "Borris is wonderful"
end

=begin 
  So in general to access block variables we use ||

  eg
  method_name do |block_variable, another_block_variable, ...|
    # code that uses block_variable, another_block_variable, ...
  end

  or 
  method_name { |block_variable, another_block_variable, ...|
    # code that uses block_variable, another_block_variable, ...
  }
=end