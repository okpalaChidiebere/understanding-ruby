# the gets method is used to get input from the user interactively via terminal. its similar to `cin` in C++. This input is always converted to a string

puts "What is your name?"
name = gets # FYI: gets method captures the RETURN character which is an endline. eg "inputFromTerminal\n" you will need to invoke the `chomp`` method on a string to remove the endline. So you can do gets.chomp
puts "Your name is #{name.chomp}? Awesome!"
