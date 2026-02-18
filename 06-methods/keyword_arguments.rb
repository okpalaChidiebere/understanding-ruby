# keyword arguments are a way to pass arguments to a method using a hash-like syntax, where the keys are the names of the parameters and the values are the values of the arguments. This allows you to pass arguments in any order and makes it easier to read and understand the code, especially when there are many parameters. Keyword arguments are defined in the method signature using a colon (:) after the parameter name, and they can also have default values.

def greet(name:, greeting: "Hello") # name is a required keyword argument because it does not have a default value, while greeting is an optional keyword argument because it has a default value of "Hello". This means that when we call the greet method, we must provide a value for the name parameter, but we can choose to omit the greeting parameter and it will use the default value instead.
  puts "#{greeting}, #{name}!"
end

greet(name: "Alice") # this will print "Hello, Alice!" because we are only passing the name argument, and the greeting argument will use its default value of "Hello". Ruby will throw an error if we try to call the greet method without providing a value for the name parameter, because it is a required keyword argument. So if we try to call greet(greeting: "Hi") or greet(), it will raise an ArgumentError because we are not providing a value for the required name parameter. However, if we provide a value for the name parameter, we can choose to omit the greeting parameter and it will use its default value, or we can provide a value for the greeting parameter as well. For example, greet(name: "Bob", greeting: "Hi") will print "Hi, Bob!" because we are providing values for both the name and greeting parameters.

# You can also use the double splat operator (**) to pass a hash of keyword arguments to a method. This allows you to pass a variable number of keyword arguments to a method, and it can be useful when you want to pass a hash of options or configurations to a method.
def configure(options = {})
  puts "Configuring with the following options:"
  options.each do |key, value|
    puts "#{key}: #{value}"
  end
end

configure(timeout: 30, retries: 5, verbose: true) # this will print the options that we are passing to the configure method in a readable format. The options hash is created using the keyword arguments syntax, and it is passed to the configure method as a single argument. The configure method then iterates over the options hash and prints each key-value pair in a readable format. This allows us to easily pass a variable number of options to the configure method without having to define a specific number of parameters for each option.

# You can mix positional arguments and keyword arguments in the same method, but the positional arguments must come before the keyword arguments in the method signature. This allows you to have a flexible method that can accept both types of arguments, but it also requires you to be careful about the order of the arguments when you call the method.
def create_user(name, age, email:, admin: false) # name and age are positional arguments, while email and admin are keyword arguments. The positional arguments must come before the keyword arguments in the method signature, which means that when we call the create_user method, we must provide values for the name and age parameters first, followed by the keyword arguments for email and admin.
  puts "Creating user with the following details:"
  puts "Name: #{name}"
  puts "Age: #{age}"
  puts "Email: #{email}"
  puts "Admin: #{admin}"
end

create_user("Alice", 30, email: "alice@example.com", admin: true) # this will print the details of the user that we are creating. We are passing the name and age as positional arguments, and then we are passing the email and admin as keyword arguments. The create_user method will then print all of the details of the user in a readable format. This allows us to easily create a user with a mix of positional and keyword arguments, but we need to be careful about the order of the arguments when we call the method, because if we try to call create_user(email: "