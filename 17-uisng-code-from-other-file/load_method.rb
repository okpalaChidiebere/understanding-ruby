
puts "welcome to my program!"

load "another_file.rb" # this will load the code from the another_file.rb file from the same folder and execute it. So when we run this program, it will print "welcome to my program!" and then it will load the code from the another_file.rb file and execute it, which will print "I'm on the other file!" and then it will define the some_method method and the SomeClass class with its some_method method.
# load("./17-input-output/another_file.rb") # this is  to show you that the load is just a method

some_method # we can invoke the some_method method that is defined in the another_file.rb file because we have loaded the code from that file using the load method, so now we have access to all the methods and classes that are defined in that file, including the some_method method, which will print "This is some method that is defined in another file." when we call it.


# load when called multiple times will reload the code from the file and execute it again, so if we call load "another_file.rb" again, it will print "I'm on the other file!" again and it will redefine the some_method method and the SomeClass class again
load "another_file.rb" # this will load the code from the another_file.rb file again and execute it again, which will print "I'm on the other file!" again and then it will redefine the some_method method and the SomeClass class again. So when we run this program, it will print "welcome to my program!" and then it will print "I'm on the other file!" twice because we are loading the code from the another_file.rb file twice using the load method.

# this can slow down your program if you are loading a large file multiple times, so it is important to use the load method with caution and only when necessary. If you need to load a file only once, you can use the require method instead of the load method, which will only load the file once and will not reload it if it is called again. So if you want to load a file only once, you can use require "another_file.rb" instead of load "another_file.rb".

# an option to make sure you load the file only once is to use the require method instead of the load method, which will only load the file once and will not reload it if it is called again. So if you want to load a file only once, you can use require "another_file.rb" instead of load "another_file.rb". This will ensure that the code from the another_file.rb file is only loaded and executed once, even if you call require "another_file.rb" multiple times in your program. So when you run this program, it will print "welcome to my program!" and then it will print "I'm on the other file!" only once because we are using the require method to load the code from the another_file.rb file, which will only load it once and will not reload it if we call require "another_file.rb" again.

