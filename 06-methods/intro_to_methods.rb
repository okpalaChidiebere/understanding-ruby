=begin
 When defining a method in Ruby, it must start with `def` to mark the 
 beginning of the method and `end` to mark the end of the method definition
=end

#define the method with no argument
def introduce_yourself 
  puts "I am handsome"
end

#invoke the method
introduce_yourself

#another way to invoke
introduce_yourself()

puts

#define the method an argument. With Ruby, the argument are not statically typed, so you can pass any type of argument to the method
def praise_self(name)
  puts "#{name} is amazing" #this method return nil because puts method returns nil
end

praise_self("Chidi")
praise_self "Anthony" # This is valid. You can skip the parenthesis
# praise_self # ArgumentError
# praise_self "Chidi", "Anthony" # ArgumentError of too many argument

puts

defaultName = "Chidi"
action_star = "Anthony"
#define the method with two argument
def praise_person(name, age)
  defaultName = "Ifeanyi" # this local variable will only exist with this function
  puts "#{name.upcase} is amazing" # the name argument is a string, so we can call string method on it like upcase. The code will throw an error if we pass argument that don't have the upcase method implemented
  puts "They are #{age} years old"
  puts action_star # this will throw an error because action_star is not defined in the scope of this method. The variable action_star is defined outside the method, so it is not accessible inside the method. This is because of variable scope in Ruby. Variables defined outside a method are not accessible inside the method and vice versa.
end

puts defaultName # prints Chidi
praise_person("Chidi", 27)
puts defaultName # prints Chidi because the local variable defaultName inside the method is different from the defaultName outside the method. They are in different scope. The defaultName inside the method is not accessible outside the method and vice versa.

# praise_person(20, 27) # runtime error

puts

# function with a return value
def add_two_numbers(num1, num2)
  # explicit return. This is used when you want to define an early return in a method
  # return num1 + num2

  # implicit return. This is more common practice in ruby to no explicitly write return on the last line of code of a method. Ruby know to return the logic
  num1 + num2
end

res = add_two_numbers(3, 5)
puts res

puts

=begin 
  This function returns a string
  In Ruby, the optional params MUST be defined after the required params. So the first argument here is required and second one is optional
  suffix argument has a default value of "The great". So if suffix is an optional argument
=end
def title_assigner(name, suffix = "The Great")
  "#{name} #{suffix}" # implicit return. This is the same as return "#{name} #{suffix}"
  # return "#{name} #{suffix}" # this is the same as the line above. The last line of code in a method is automatically returned, so we don't need to explicitly write return here. This is called explicit return in Ruby.
end
puts title_assigner "Chidi", "The Wiseman" # prints   `Chidi The Wiseman`
puts title_assigner("Chidi")  # prints   `Chidi The Great`


def add_two_numbers(num1, num2)
  puts "The sum of #{num1} and #{num2} is #{num1 + num2}"
end

result = add_two_numbers(3, 5)
puts result # prints nil because the add_two_numbers method does not return anything, it only prints the sum of the two numbers. The puts method returns nil, so the add_two_numbers method also returns nil.


def calculate_meal_cost(cost,percentage = 0.20)
  tip = cost * percentage / 100
  total_cost = cost + tip
  total_cost
end

def string_adder(str1="", str2="")
  str1+" "+str2
end


# unlimited number of arguments. This is called splat operator. It allows us to pass in an unlimited number of arguments to a method. The arguments will be passed in as an array.
# Note: The splat operator necessarily don't have to be the only argument passed into a function but the splat operator MUST be the last parameter in the method definition. You can only have ONE splat operator in a method definition. The splat operator will collect all the remaining arguments passed in to the method and put them in an array.
def sum_of_numbers(*numbers)
  # here the numbers argument is an array of all the arguments passed in to the method. So we can use the sum method to sum up all the numbers in the array and return the result.
  numbers.sum
end

puts sum_of_numbers(1, 2, 3, 4, 5) # prints 15
puts sum_of_numbers(10, 20) # prints 30
puts sum_of_numbers() # prints 0 because the sum of an empty array is 0



# in ruby, the arguments passed into a method are passed by reference. This means that if we pass in an array or a hash into a method and modify it inside the method, the original array or hash will be modified outside the method as well. This is because the variable that holds the array or hash is actually a reference to the object in memory, so when we modify the object in memory, we are modifying the same object that the variable is referencing.
# in other programming languages like JavaScript, the arguments passed into a function are passed by value (copy of the value is passed into the function), so if we modify the argument inside the function, the original value outside the function will not be modified. This is because in JavaScript, when we pass in an array or an object into a function, we are actually passing in a reference to the object in memory, but we are passing in a copy of that reference, so when we modify the object in memory, we are modifying a different object than the one that the original variable is referencing.
def modify_array(arr)
  arr << "modified"
end

my_array = ["original"]
modify_array(my_array)
puts my_array # prints ["original", "modified"] because the modify_array method modifies the original array that my_array is referencing. So when we print my_array after calling the modify_array method, we see that it has been modified.  


# if you want to avoid modifying the original array or hash passed into a method, you can create a copy of the array or hash inside the method and modify the copy instead. This way, the original array or hash will not be modified outside the method.
def modify_array_without_modifying_original(arr)
  arr_copy = arr.dup # create a copy of the array using the dup method
  arr_copy << "modified"
  arr_copy # return the modified copy of the array
end

my_array = ["original"]
modified_array = modify_array_without_modifying_original(my_array)
puts my_array # prints ["original"] because the original array is not modified
puts modified_array # prints ["original", "modified"] because the modified array is a copy of the original array that has been modified inside the method.

# or you can re assign the variable to a new array or hash inside the method. This way, the original array or hash will not be modified outside the method because we are re-assigning the variable to a new object in memory, so we are not modifying the original object that the variable is referencing.
def modify_array_without_modifying_original(arr)
  arr = arr + ["modified"] # re-assign the variable to a new array that is the result of concatenating the original array with a new array that contains the modified string. This way, we are not modifying the original array that arr is referencing, we are creating a new array in memory and re-assigning arr to reference that new array.
  arr # return the modified array
end

my_array = ["original"]
modified_array = modify_array_without_modifying_original(my_array)
puts my_array # prints ["original"] because the original array is not modified
puts modified_array # prints ["original", "modified"] because the modified array is a new array


# Also in ruby, built in Objects like strings, arrays, hashes, etc. are have the bang methods that modify the object in place. So if you call a bang method on a string, it will modify the original string object that the variable is referencing. This is because the bang methods are designed to modify the object in place, so they will modify the original object that the variable is referencing. For example, if you call the upcase! method on a string, it will modify the original string object that the variable is referencing and convert all the characters in the string to uppercase. If you call the upcase method without the bang, it will return a new string with all the characters in uppercase, but it will not modify the original string object that the variable is referencing.
greeting = "Hello"
greeting.upcase! # this will modify the original string object that greeting is referencing and convert all the characters in the string to uppercase
puts greeting # prints "HELLO" because the upcase! method modifies the original string object that greeting is referencing and converts all the characters in the string to uppercase. If we had called the upcase method without the bang, it would have returned a new string with all the characters in uppercase, but it would not have modified the original string object that greeting is referencing, so greeting would still be "Hello".

# another example with arrays. The sort! method will modify the original array object that the variable is referencing and sort the elements in place, while the sort method will return a new array with the elements sorted, but it will not modify the original array object that the variable is referencing.
numbers = [3, 1, 2]
numbers.sort! # this will modify the original array object that numbers is referencing and sort the elements in place
puts numbers # prints [1, 2, 3] because the sort! method modifies the original array object that numbers is referencing and sorts the elements in place. If we had called the sort method without the bang, it would have returned a new array with the elements sorted, but it would not have modified the original array object that numbers is referencing, so numbers would still be [3, 1, 2].


# if you dont want to use  the bag you can use
new_numbers = numbers.sort # this will return a new array with the elements sorted, but it will not modify the original array object that numbers is referencing
puts new_numbers # prints [1, 2, 3] because the sort method returns a new array with the elements sorted, but it does not modify the original array object that numbers is referencing, so numbers is still [3, 1, 2]
puts numbers # prints [3, 1, 2] because the sort method does not modify the original array object that numbers is referencing, so numbers is still [3, 1, 2]