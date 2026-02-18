# A Set is an unordered data structure that 
# guarantees the uniqueness of its values. 
# Sets solve the problem of duplication.
#
# Ruby 3.2 autoloads Set class when code uses it
# In earlier versions, we need to require "set" file

require "set"

seasons = Set.new(["Fall", "Winter", "Spring", "Summer"])
p seasons.length
p seasons.include?("Winter")
p seasons.include?("winter")
p seasons.add("Hamathan")

seasons.each { |season| p season }

seasons.delete("Winter")

p seasons # <Set: {"Fall", "Spring", "Summer", "Hamathan"}>