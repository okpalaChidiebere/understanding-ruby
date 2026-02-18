# lambda = is a nameless method. They are similar to Procs, but they have some differences in how they handle arguments and return values. Lambdas are created using the `lambda` keyword or the `->` syntax, and they can take arguments just like regular methods. However, when a lambda is called, it checks the number of arguments passed to it and raises an error if the number of arguments does not match the number of parameters defined in the lambda. This is different from Procs, which do not check the number of arguments passed to them and will simply ignore any extra arguments or assign nil to any missing arguments.

# example of a lambda that takes two parameters and returns their sum
add = lambda { |a, b| a + b } # another way to write lambda is add = ->(a, b) { a + b }
puts add.call(2, 3) # this will print 5 because we are passing the arguments 2 and 3 to the lambda, and the lambda is using those arguments to calculate the sum and return it. If we try to call the lambda with a different number of arguments, it will raise an error.
# puts add.call(2) # this will raise an error because we are only passing one argument to the lambda, but the lambda expects two arguments. So it will raise an ArgumentError because the number of arguments does not match the number of parameters defined in the lambda.
# puts add.call(2, 3, 4) # this will also raise an error because we are passing three arguments to the lambda, but the lambda expects only two arguments. So it will raise an ArgumentError because the number of arguments does not match the number of parameters defined in the lambda.

# when lambas return a value, they return to the point where they were called, just like regular methods. This is different from Procs, which return from the context where they were defined, which can lead to unexpected behavior if you are not careful. So when you use a lambda, you can be sure that it will return to the point where it was called, and you can use it in a more predictable way than a Proc.

def execute_lambda
  puts "This is the method that takes a lambda as an argument."
  result = yield(2, 3) # yielding control to the lambda and passing arguments to it. The lambda will return the result of adding the two numbers, which will be stored in the result variable.
  puts "The result of the lambda is: #{result}" # this will print the result of the lambda, which is 5 in this case.
  puts "This is the method after executing the lambda."
end

execute_lambda(&add) # this will execute the add lambda and pass it as a block to the execute_lambda method using the `&` operator. The execute_lambda method will yield control to the add lambda and pass it the arguments 2 and 3, which will return 5 and print it as part of the output of the execute_lambda method.