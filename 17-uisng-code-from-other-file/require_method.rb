
puts "welcome to my program!"

require "./another_file" # with require you must add the path to the file you want to load, and it will only load the file once and will not reload it if it is called again. The .rb is also optional. So if you want to load a file only once, you can use require "another_file.rb" instead of load "another_file.rb". This will ensure that the code from the another_file.rb file is only loaded and executed once, even if you call require "another_file.rb" multiple times in your program. So when you run this program, it will print "welcome to my program!" and then it will print "I'm on the other file!" only once because we are using the require method to load the code from the another_file.rb file, which will only load it once and will not reload it if we call require "another_file.rb" again.

# require_relative "another_file" # you can use require relative if you want to not use the `./`

some_method # we can invoke the some_method method that is defined in the another_file.rb file because we have loaded the code from that file using the load method, so now we have access to all the methods and classes that are defined in that file, including the some_method method, which will print "This is some method that is defined in another file." when we call it.


