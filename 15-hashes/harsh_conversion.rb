# to_a converts a hash to an array of key-value pairs, where each pair is represented as a two-element array.
my_hash = {
  name: "Ebube",
  age: 30,
  city: "Lagos"
}
puts my_hash.to_a # [[:name, "Ebube"], [:age, 30], [:city, "Lagos"]]

# to_h converts an array of key-value pairs back to a hash. The array should be in the format of an array of two-element arrays, where the first element is the key and the second element is the value.
my_array = [[:name, "Ebube"], [:age, 30], [:city, "Lagos"]]
puts my_array.to_h # {:name=>"Ebube", :age=>30, :city=>"Lagos"} 