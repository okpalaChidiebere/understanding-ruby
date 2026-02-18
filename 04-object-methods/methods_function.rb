# In ruby all Class defined has methods function that you can call on it to get a list of all the methods that are available to you when working with an instance of that class. This is useful when you want to see what methods are available to you when working with an object of a certain class, and it can also be helpful for debugging purposes when you want to see what methods are being called on an object.

# you can also call the methods function on an instance of a class to get a list of all the methods that are available to you when working with that instance. This is useful when you want to see what methods are available to you when working with a specific object, and it can also be helpful for debugging purposes when you want to see what methods are being called on a specific object.

# for example, if we have a string object, we can call the methods function on it to get a list of all the methods that are available to us when working with that string object. This will include all the methods that are defined in the String class, as well as any methods that are defined in the Object class, which is the parent class of all classes in Ruby.


# this will print out all the methods that we can call on a string object. This is useful when you want to see what methods are available to you when working with a string object. You can also do this with any other object in Ruby, like arrays, hashes, etc.
p "hello world".methods 


integer_methods = 10.methods
float_methods = 3.14.methods

p float_methods - integer_methods # this will print out all the methods that are available to us when working with a float object but not when working with an integer object. This can be useful when you want to see what methods are specific to a certain class and not available in another class. In this case, we are seeing what methods are specific to the Float class and not available in the Integer class.
p float_methods & integer_methods # this will print out all the methods that are available to us when working with both a float object and an integer object. This can be useful when you want to see what methods are common to both classes and can be used with both types of objects. In this case, we are seeing what methods are common to both the Float class and the Integer class, which means that these methods can be used with both float and integer objects.