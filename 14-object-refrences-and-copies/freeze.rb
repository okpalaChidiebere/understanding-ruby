# freeze - makes the object immutable. This means that you cannot modify the object after it has been frozen. This is useful when you want to prevent accidental modification of an object that should not be changed. For example, if you have a constant string that you want to use throughout your code, you can freeze it to prevent it from being modified.

# when you freeze an object, it becomes immutable. This means that you cannot modify the object after it has been frozen. If you try to modify a frozen object, you will get a runtime error.

# example with strings
greeting = "Hello"
greeting.freeze # we are freezing the string object that greeting is referencing in memory. You can also do this in one line like this: greeting = "Hello".freeze
puts greeting # Hello
greeting << " World" # this will throw a runtime error because we are trying to modify a frozen string object
greeting.upcase! # this will also throw a runtime error because we are trying to modify a frozen string object


greeting_duplicate = greeting.dup # we are creating a duplicate of the frozen string object that greeting is referencing in memory. The duplicate string object is not frozen, so we can modify it.
puts greeting_duplicate # Hello
greeting_duplicate << " World" # this will work because we are modifying the duplicate string object that is not frozen
puts greeting_duplicate # Hello World