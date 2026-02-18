# monkey patching is the ability to add new methods or modify existing methods of a class at runtime. This can be useful for adding new functionality to a class without having to modify the original source code of the class. However, it can also be dangerous if not used carefully, because it can lead to unexpected behavior if you are not careful. So it is important to use monkey patching with caution and only when necessary.


class Book
  attr_reader :title, :author, :pages

=begin
 this is good, but it can be a bit verbose to have to create a hash of details and then pass it to the initialize method of the Book class. A more common way to define the initialize method for a class like this is to use keyword arguments instead of a hash, which allows us to pass the details

  def initialize(details)
    @title = details[:title]
    @author = details[:author]
    @pages = details[:pages]
  end
=end

    def initialize(title:, author:, pages:100) # this is a more common way to define the initialize method for a class like this, using keyword arguments instead of a hash. This allows us to pass the details directly as keyword arguments when we create a new instance of the Book class, which can be more concise and easier to read than creating a hash of details and then passing it to the initialize method.
        @title = title
        @author = author
        @pages = pages
    end
end

# goosebumps = Book.new({title: "Night of the Living Dummy", author: "R.L. Stine", pages: 100}) # fyi: we can remove the curly braces when we are passing a hash as an argument to a method ONLy if the hash is the last or only argument of the method, so we can also write this as goosebumps = Book.new(title: "Night of the Living Dummy", author: "R.L. Stine", pages: 100) and it will work the same way because Ruby will automatically convert the keyword arguments into a hash when we pass them to the initialize method of the Book class.

goosebumps = Book.new(title: "Night of the Living Dummy", author: "R.L. Stine", pages: 100) # this will create a new instance of the Book class with the title "Night of the Living Dummy", the author "R.L. Stine", and 100 pages. The initialize method of the Book class will be called with the keyword arguments, and it will set the instance variables @title, @author, and @pages accordingly.

# goosebumps.read # this will throw an error because the Book class does not have a read method defined. So when we try to call the read method on an instance of the Book class, it will raise a NoMethodError because the read method is not defined in the Book class.

# patching the Book class to add a new method called read. This is an example of monkey patching, where we are adding a new method to an existing class at runtime. We can do this by reopening the Book class and defining the new method inside it.
class Book
  def read
    1.step(pages, 10) { |page| puts "Reading page #{page}" }
    puts "Done! #{title} was a great book!"
  end
end

goosebumps.read

# you can apply thesame patch to build in ruby method but it can lead to unexpected behavior if you are not careful. For example, if you patch the String class to add a new method called shout, it will affect all instances of the String class in your program, which can lead to unexpected behavior if you are not careful. So it is important to use monkey patching with caution and only when necessary.
class String
  def shout
    upcase + "!!!"
  end
end

puts "hello".shout # this will print HELLO!!! because we have added the shout method to the String class, so now all instances of the String class have access to the shout method, and when we call it on the string "hello", it will return the uppercase version of the string with three exclamation marks added to the end.