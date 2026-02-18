module A
  def whatever
    "Whatever"
  end

  def some_method
    "Hello from A"
  end
end

module B
  def some_method
    "Hello from B"
  end
end

class SomeClass
  include B
  include A
end

some_object = SomeClass.new
puts some_object.some_method # prints "Hello from A" because in a scenario where there are methods with thesame name that exists in both modules, ruby picks the last one
puts some_object.whatever