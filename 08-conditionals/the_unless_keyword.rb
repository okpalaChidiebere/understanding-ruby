# unless
# *** execute a section of code if a condition is false
# Definition: "except if" -> "Run this code except if a condition is true"
# This helps us write code like a more human language
 

passCode = "starwars"

# if passCode != "whiskers"
#   puts "Incorrect password"
# else
#   puts "Welcome to the system"
# end
# 

# If we wanted to write only one if statement, this is where the unless syntax is useful
# if !passCode == "whiskers"
#   puts "Incorrect password"
# end
 
unless passCode == "whiskers"
  # this code wil run unless the condition is valid
  puts "Incorrect password"
end

# one line syntax for unless statement
puts "Incorrect password" unless passCode == "whiskers"