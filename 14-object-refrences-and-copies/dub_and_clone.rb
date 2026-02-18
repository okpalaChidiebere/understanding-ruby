# in ruby, everything is an object. So when we assign a variable to an object, we are actually assigning a reference to that object in memory. So when we assign a variable to another variable, we are actually assigning a reference to the same object in memory. So when we modify the object through one variable, it will affect the other variable because they are both referencing the same object in memory. This is called pass by reference.

a = [1, 2, 3]
b = a # b is now referencing the same array object in memory as a
puts a # [1, 2, 3]
puts b # [1, 2, 3]

b << 4 # we are modifying the array object that both a and b are referencing in memory
puts a # [1, 2, 3, 4]
puts b # [1, 2, 3, 4]
puts a.object_id # 70164438065860
puts b.object_id # 70164438065860. a and b are referencing the same


# to create a copy of an object in memory, we can use the `dup` method. This will create a new object in memory that is a copy of the original object. So when we modify the new object, it will not affect the original object because they are now referencing different objects in memory. This is called pass by value.
a = [1, 2, 3]
b = a.dup # b is now referencing a new array object in memory that is a copy of the original array object that a is referencing in memory
puts a # [1, 2, 3]
puts b # [1, 2, 3]
b << 4 # we are modifying the new array object that b is referencing in memory
puts a # [1, 2, 3]
puts b # [1, 2, 3, 4]
puts a.object_id # 70164438065860
puts b.object_id # 70164438065820. a and b are referencing different objects

# another example with strings
str1 = "Hello"
str2 = str1 # str2 is now referencing the same string object in memory as str1
puts str1 # Hello
puts str2 # Hello   
str2 << " World" # we are modifying the string object that both str1 and str2 are referencing in memory
puts str1 # Hello World
puts str2 # Hello World 

# to create a copy of a string object in memory, we can use the `dup` or `clone` method. This will create a new string object in memory that is a copy of the original string object. So when we modify the new string object, it will not affect the original string object because they are now referencing different objects in memory.
str1 = "Hello"
str2 = str1.clone # str2 is now referencing a new string object in memory that is a copy of the original string object that str1 is referencing in memory
puts str1 # Hello
puts str2 # Hello
str2 << " World" # we are modifying the new string object that str2 is referencing in memory
puts str1 # Hello
puts str2 # Hello World