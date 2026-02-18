# we use Proc objects to store blocks of code that can be passed around and executed later. A Proc object is created using the `Proc.new` method or the `proc` method. The `Proc.new` method takes a block of code and returns a Proc object that can be stored in a variable and called later.
# Proc.new and proc are essentially the same thing, they both create a Proc object that can be called later. The only difference is that `Proc.new` is a method that is defined on the Proc class, while `proc` is a method that is defined on the Kernel module. So you can use either `Proc.new` or `proc` to create a Proc object, and they will both work the same way. The choice between them is mostly a matter of style and convention, but `proc` is more commonly used and more concise, so its better to use `proc` for readability and consistency with the rest of the code.
# Proc ignores extra arguments passed to it and assigns nil to any missing arguments. This is different from lambdas, which check the number of arguments passed to them and raise an error if the number of arguments does not match the number of parameters defined in the lambda.


my_proc = Proc.new do
  puts "This is a Proc object that contains a block of code."
end

# you can call a Proc object using the `call` method. This will execute the block of code that is stored in the Proc object.
my_proc.call

# you can also pass arguments to a Proc object when you call it. The block of code in the Proc object can take parameters just like a regular method, and you can pass arguments to those parameters when you call the Proc object.
my_proc_with_args = proc do |name|
  puts "Hello, #{name}!"
end

my_proc_with_args.call("Ebube") # this will print "Hello, Ebube!" because we are passing the argument "Ebube" to the block of code in the Proc object, and the block of code is using that argument to print a greeting message.


to_cubes = proc { |number| number ** 3 }
puts to_cubes.call(3) # this will print 27 because we are passing the argument 3 to the block of code in the Proc object, and the block of code is using that argument to calculate the cube of the number and return it.   
a = [1, 2, 3, 4, 5]
a.each(&to_cubes) # this will print 1, 8, 27, 64, 125 because we are using the `each` method to iterate over the array and passing the `to_cubes` Proc object as a block to the `each` method using

is_senior = proc { |age| age >= 65 }
ages = [10, 20, 30, 40, 50, 60, 70, 80]
senior_ages = ages.select(&is_senior)
not_senior_ages = ages.reject(&is_senior)
puts not_senior_ages # this will print [10, 20, 30, 40, 50, 60] because we are using the `reject` method to iterate over the array of ages and passing the `is_senior` Proc object as a block to the `reject` method using the `&` operator. The `reject` method will call the `is_senior` Proc object for each age in the array and return a new array that contains only the ages that do not satisfy the condition defined in the `is_senior` Proc object, which is ages that are less than 65. So the `reject` method will return an array of ages that are not considered senior, which is [10, 20, 30, 40, 50, 60].   
puts senior_ages # this will print [70, 80] because we are using the `select` method to iterate over the array of ages and passing the `is_senior` Proc object as a block to the `select` method using the `&` operator. The `select` method will call the `is_senior` Proc object for each age in the array and return a new array that contains only the ages that satisfy the condition defined in the `is_senior` Proc object, which is ages that are greater than or equal to 65. So the `select` method will return an array of ages that are considered senior, which is [70, 80].   


# can pass the procedure into function that takes a block
#eg
def execute_proc(proc)
  puts "This is the method that takes a Proc object as an argument."
  proc.call
  puts "This is the method after executing the Proc object."
end

execute_proc(my_proc) # this will execute the block of code in the my_proc Proc object

# if the want a method to take in other arguments as well as a Proc object, you can define the method to take those arguments and the Proc object as parameters. Then you can call the Proc object within the method and pass the other arguments to it as needed.
def execute_proc_with_args(proc, name)
  puts "This is the method that takes a Proc object and a name as arguments."
  proc.call(name) # calling the Proc object and passing the name argument to it
  puts "This is the method after executing the Proc object."
end

execute_proc_with_args(my_proc_with_args, "Ebube") # this will execute the block of code in the my_proc_with_args Proc object and pass the argument "Ebube" to it, which will print "Hello, Ebube!"


# ruby can convert a Proc object into a block when you pass it to a method that takes a block argument. This is done using the `&` operator, which tells Ruby to convert the Proc object into a block when passing it to the method. So if you have a method that takes a block argument and you want to pass a Proc object to it, you can use the `&` operator to convert the Proc object into a block and pass it to the method. This allows you to use Proc objects as blocks in methods that expect blocks, even if the Proc object is not the first argument in the method.
def execute_block_with_args(name)
  puts "This is the method that takes a name as an argument and a block."
  yield(name) # yielding control to the block and passing the name argument to it
  puts "This is the method after executing the block."
end

execute_block_with_args("Ebube", &my_proc_with_args) # this will execute the block of code in the my_proc_with_args Proc object and pass the argument "Ebube" to it, which will print "Hello, Ebube!"

# ruby can also convert a block into a Proc object when you pass it to a method that takes a Proc object as an argument. This is done using the `&` operator, which tells Ruby to convert the block into a Proc object when passing it to the method. So if you have a method that takes a Proc object as an argument and you want to pass a block to it, you can use the `&` operator to convert the block into a Proc object and pass it to the method. This allows you to use blocks as Proc objects in methods that expect Proc objects, even if the block is not the first argument in the method.
def execute_proc_with_block(name, &proc)
  puts "This is the method that takes a name and a Proc object as arguments."
  proc.call(name) # calling the Proc object and passing the name argument to it
  puts "This is the method after executing the Proc object."
end

execute_proc_with_block("Ebube") do |name| # this block will be converted into a Proc object and passed to the method as the second argument
  puts "Hello, #{name}!" # this will print "Hello, Ebube!" because the block is using the name argument passed to it to print a greeting message.
end