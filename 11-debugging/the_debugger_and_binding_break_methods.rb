# you import the debug library from ruby to use the debugger.
# run the file in terminal. Ruby will pause at all of the `debugger` keyword
# type the `continue` or shortcut `c` keyword to go to the next debugger until the program finishes. You can use `binding.break` keyword as well.
# type the `step` shortcut `s` keyword to go to the next line and not the next debugger. Step is usually used for debugging iterations
# type the `quit` shortcut `q` keyword to exit terminate the debugging entirely to go back to the terminal
# type the `info` shortcut `i` keyword to get all the current variable and their value at that current point of paused state during debugging

require "debug"

candy = "Sour patch Kids"
puts "I love eating #{candy}"

# the program will pause here. So you can inspect all variables declared before this point like candy
debugger

drink = "Pepsi"
puts "I love drinking #{drink}"

# the program will pause here. So you can inspect all variables declared before this point like candy and drink
debugger

puts "This is the end of the program"