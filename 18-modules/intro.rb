# Modules in Ruby is like Namespace in PHP. You use modules to group functionalities into a container. Its similar to directories in your computer


# Modules are not classes; we cannot create "instances" of a module.

module LengthConversions

# this is just your regular ruby  code where you write whatever functionality you want; you just wrapped it in a module.
  def self.miles_to_feet(miles)
    miles * 5280
  end

  def self.miles_to_inches(miles)
    feet = miles_to_feet(miles)
    feet * 12
  end

  def self.miles_to_centimers(miles)
    inches = miles_to_inches(miles)
    inches * 2.54
  end


end

puts LengthConversions.miles_to_feet(100)
puts LengthConversions.miles_to_inches(200)
puts LengthConversions.miles_to_centimers(300)