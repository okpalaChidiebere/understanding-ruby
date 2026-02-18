class Plane
    # example of a class instance Variables and methods. A class variable is a variable that is shared among all instances of a class. It is defined using the @@ syntax, and it can be accessed and modified by all instances of the class. In this case, we have a class variable called @@totalPlanes that keeps track of the total number of planes that have been created. Every time we create a new instance of the Plane class, we increment the @@totalPlanes variable by 1 to keep track of how many planes have been created in total.
    @@totalPlanes = 0

    def initialize(numEngines)
        @numEngines = numEngines
        enginesActive = false # this variable will only be accessible by the initialize method
        @@totalPlanes += 1
    end

    def self.totalPlanes
        @@totalPlanes
    end 

    def totalPlanes
        @@totalPlanes
    end

    def details
        self.nil_details
        startEngines # ruby will use the self keyword implicitly when we call startEngines, so it is the same as calling self.startEngines. In Ruby, when we call a method without an explicit receiver, it will use self as the receiver by default. So when we call startEngines, it will be the same as calling self.startEngines, which means that it will call the startEngines method on the current instance of the Plane class that is calling the details method. This is a common convention in Ruby, where we can omit the self keyword when calling methods on the current instance, but we can also use it explicitly if we want to make it clear that we are calling a method on the current instance. So in this case, we can call startEngines without the self keyword, and it will still work because Ruby will use self as the receiver by default when we call a method without an explicit receiver.
    end

    # we use this to understand self
    def nil_details
        # puts "This plane has #{@numEngines} engines and the engines are currently #{@enginesActive ? "active" : "inactive"}."
        puts "Is it nil: #{self.nil?}"

        # you can also use 
        # puts "Is it nil: #{nil?}"
        # because when we call nil? without an explicit receiver, it will use self as the receiver by default, so it will be the same as calling self.nil?. 
    end

    # you can override the equality operator (==) for a class to define how instances of the class should be compared for equality. By default, the == operator compares the object IDs of the instances, which means that two instances of a class will only be considered equal if they are the same object in memory. However, you can override the == operator to compare the attributes of the instances instead, which allows you to define what it means for two instances of the class to be considered equal based on their attributes rather than their object IDs. This can be useful for classes where you want to consider two instances equal if they have the same values for certain attributes, even if they are different objects in memory.
    # this basic but if you really want to implement the comparing objects consider mixing Comparable Module. Look at the Modules folder to know how
    def ==(other)
        self.class == other.class && self.numEngines == other.numEngines
    end

    def class_details
        puts "The class of this object is: #{self.class}" # here we must use self to call the class method to avoid our code crashing  so that we let ruby know that we are not using the class keyword that is used to define a class, but we are actually calling the class method on the current instance of the Plane class. So we need to use self.class to call the class method on the current instance and get the class of the object. If we just use class without self, it will be interpreted as a syntax error because it will be confused with the class keyword that is used to define a class.
    end

    #adding a private method to the Vehicle class. Every method and variables defined after the private keyword will be a private. So you want to use this keyword at the end of your class definition to make all the methods and variables defined after it private. Private methods can only be called from within the class, and they cannot be called from outside the class or from subclasses. This is useful for encapsulating the internal implementation details of a class and preventing external code from accessing or modifying those details directly. So if you have a method that is only meant to be used internally within the class, you can make it private to ensure that it cannot be called from outside the class or from subclasses, which can help to maintain the integrity of your class and prevent unintended side effects from external code.
    private 
    def startEngines
        puts "starting engines…"
        @enginesActive = true # this method is an instance variable different from the the one in the initialize method because of the `@` prefix before the name
    end

    # adding a protected method to the Vehicle class. Every method and variables defined after the protected keyword will be a protected. So you want to use this keyword at the end of your class definition to make all the methods and variables defined after it protected. Protected methods can only be called from within the class and its subclasses, but they can also be called from other instances of the same class or its subclasses. This is useful for allowing certain methods to be accessible to other instances of the same class or its subclasses, while still preventing external code from accessing those methods directly. So if you have a method that is meant to be used by other instances of the same class or its subclasses, but you don't want it to be accessible from outside the class, you can make it protected to allow access from other instances of the same class or its subclasses, while still preventing access from external code.
    protected
    def numEngines        
        @numEngines
    end
    def protected_method
        puts "This is a protected method."
    end
end

p Plane.new(4) # #<Plane:0x00007ff7b28c8e18 @numEngines=4, @enginesActive=false>
p Plane.totalPlanes # 1 because we have created one instance of the Plane class, so the @@totalPlanes class variable has been incremented once, resulting in a total of 1 plane that has been created.
myPlane = Plane.new(4)
myPlane.nil_details # Is it nil: false because self refers to the instance of the class that is calling the method. So in this case, self refers to the instance of the Plane class that is calling the details method, which is myPlane. Since myPlane is an instance of the Plane class and not nil, self.nil? will return false. If we were to call details on a nil object, then self.nil? would return true.
myPlane.details # prints Is it nil: false and then starting engines… because the details method calls the nil_details method, which checks if self is nil and prints the result, and then it calls the startEngines method, which prints "starting engines…". So when we call details on myPlane, it will first check if myPlane is nil (which it is not), and then it will start the engines.
p myPlane.totalPlanes # 2 because we have created two instances of the Plane class, so the @@totalPlanes class variable has been incremented twice, resulting in a total of 2 planes that have been created.
p myPlane.methods.sort # this will print out all the methods that we can call on the myPlane object, which is an instance of the Plane class. This includes all the methods that are defined in the Plane class, as well as any methods that are defined in the Object class, which is the parent class of all classes in Ruby. The methods are sorted alphabetically for easier reading.

myPlane2 = Plane.new(4)
puts myPlane == myPlane2 # true because we have overridden the == operator in the Plane. This is also equivalent to calling myPlane.==(myPlane2), which will call the == method that we defined in the Plane class, and it will compare the class and numEngines attributes of both instances to determine if they are considered equal. Since both myPlane and myPlane2 are instances of the Plane class and they both have the same number of engines (4), the == method will return true, indicating that they are considered equal based on their attributes rather than their object IDs.

class Vehicle
    def initialize(color = "blue", wheels = 4, horn = "Beep beep!")
        @color = color
        @wheels = wheels
        @horn = horn
    end

    # A class method is a method that is called on the class itself, rather than on an instance of the class. Class methods are defined using the self keyword in the method definition, and they can be called directly on the class without needing to create an instance of the class first. Class methods are often used for utility methods that are related to the class but do not require access to instance variables or instance methods. In this case, we have a class method called car that creates a new instance of the Vehicle class with specific attributes (color, wheels, and horn) and returns it. This allows us to create a new Vehicle object with those attributes without having to specify them every time we create a new instance of the Vehicle class.
    def self.car
        self.new("red", 4, "Honk honk!")
    end

=begin
An alternate way to define a class method is to use the class << self syntax, which opens up the singleton class of the object and allows us to define methods on it. So we can also define the car class method like this:

class << self
    def car
        self.new("red", 4, "Honk honk!") # adding the self keyword here is optional because when we call new without an explicit receiver, it will use self as the receiver by default, so it will be the same as calling self.new("red", 4, "Honk honk!"). So we can omit the self keyword here and it will still work because Ruby will use self as the receiver by default when we call a method without an explicit receiver. So we can simply write new("red", 4, "Honk honk!") and it will create a new instance of the Vehicle class with those attributes and return it.
    end

    # ... you can add more class methods here if you want to, and they will all be defined on the singleton class of the Vehicle class, which means that they will all be class methods that can be called directly on the Vehicle class without needing to create an instance of the Vehicle class first.
end

This is just another way to define a class method, and it achieves the same result as using the def self.car syntax. Both of these will create a class method called car that can be called directly on the Vehicle class to create a new instance of the Vehicle class with the specified attributes.
=end

    # getter methods for the instance variables. A convention in is to have the name of the getter method be the same as the name of the instance variable without the @ symbol. So for example, for the @color instance variable, we have a getter method called color that returns the value of @color. This is a common convention in Ruby, and it allows us to access the instance variables of an object in a more intuitive way. So instead of having to call myVehicle.color to get the color of the vehicle, we can simply call myVehicle.color and it will return the value of @color for that instance of the Vehicle class.  
    def color
        @color
    end

    def wheels
        @wheels
    end

    def horn
        @horn
    end

    # setter methods for the instance variables. A convention in Ruby is to have the name of the setter method be the same as the name of the instance variable without the @ symbol, but with an = sign at the end. So for example, for the @color instance variable, we have a setter method called color= that takes a new value as an argument and assigns it to @color. This is a common convention in Ruby, and it allows us to set the instance variables of an object in a more intuitive way. So instead of having to call myVehicle.color = "red" to set the color of the vehicle, we can simply call myVehicle.color = "red" and it will set the value of @color for that instance of the Vehicle class to "red".
    def color=(new_color)
        @color = new_color
    end

    def wheels=(new_wheels)
        @wheels = new_wheels
    end

    def horn=(new_horn)
        @horn = new_horn
    end

    # it takes a lot more code to write getter and setter methods for each instance variable, so Ruby provides a convenient way to create getter and setter methods for instance variables using the attr_accessor, attr_reader, and attr_writer methods. 
    # attr_accessor :color, :wheels, :horn # this will create both getter and setter methods for the color, wheels, and horn instance variables.
    # attr_reader :color, :wheels, :horn # this will create only getter methods for the color, wheels, and horn instance variables.
    # attr_writer :color, :wheels, :horn # this will create only setter methods for the color, wheels, and horn instance variables.


    # we can also define a to_s method for our class, which will be called when we try to print an instance of the class. The to_s method should return a string representation of the object, which can be useful for debugging or for providing a more user-friendly output when we print the object. In this case, we will return a string that describes the vehicle, including its color, number of wheels, and horn sound.
    def to_s
        "This is a #{@color} vehicle with #{@wheels} wheels and a horn that goes '#{@horn}'"
    end

    def honkHorn
        puts @horn
    end
end

myVehicle = Vehicle.new
puts myVehicle.class # Vehicle
p myVehicle # #<Vehicle:0x00007ff7b28c8e18 @color="blue", @wheels=4, @horn="Beep beep!">
puts myVehicle # This is a blue vehicle with 4 wheels and a horn that goes 'Beep beep!' because we defined a to_s method for the Vehicle class, which returns a string representation of the object. So when we try to print the object using puts, it will call the to_s method and print the string representation of the object instead of the default output that we get when we use p.
myVehicle.honkHorn # Beep beep!
myVehicle.color = "red" # this will set the color of the vehicle to red using the setter method we defined for the color instance variable.
myVehicle.wheels=(6) # this is another way to call the setter method. It is equivalent to myVehicle.wheels = 6, but it uses the method call syntax instead of the assignment syntax. Both of these will set the number of wheels of the vehicle to 6 using the setter method we defined for the wheels instance variable.
puts myVehicle.color # this will print the color of the vehicle, which is now red, using the getter method we defined for the color instance variable.
puts myVehicle # This is a red vehicle with 4 wheels and a horn that goes 'Beep beep!' because we updated the color of the vehicle to red, so when we print the object again, it will reflect the updated color in the string representation of the object that is returned by the to_s method.


car = Vehicle.car # this will create a new instance of the Vehicle class using the car class method we defined, which creates a new Vehicle object with specific attributes (color: "red", wheels: 4, horn: "Honk honk!"). So when we call Vehicle.new.car, it will return a new Vehicle object with those attributes, and we can store it in the car variable.
puts car # This is a red vehicle with 4 wheels and a horn that goes 'Honk honk!' because the car variable is an instance of the Vehicle class that was created using the car class method, which sets the color to red, the number of wheels to 4, and the horn sound to "Honk honk!". So when we print the car variable, it will call the to_s method for that instance of the Vehicle class and return a string representation of the object that reflects those attributes.


require "../18-modules/mixing_in_our_own_module.rb"

=begin
  Create a Bicycle subclass that extends the Vehicle class. 
 The Bicycle subclass should override Vehicle's constructor function by 
 changing the default values for wheels from 4 to 2 and horn from 'beep beep' to 'honk honk'.
=end
class Bicycle < Vehicle
    include Purchaseable # using mixins!

    def initialize(color = "blue", wheels = 2, horn = "Ring ring!")
        # the super keyword is use to call the method with the same name from the parent class. You can use this on any method in the child class to call the method with the same name from the parent class, and it will execute the code in the parent class method before executing the code in the child class method. 
        super(color, wheels, horn) # this will call the initialize method of the parent class (Vehicle) and pass the color, wheels, and horn arguments to it. This allows us to reuse the code in the parent class to set the instance variables for the Bicycle class, while still allowing us to provide default values for those variables that are specific to bicycles (color: "blue", wheels: 2, horn: "Ring ring!"). So when we create a new instance of the Bicycle class, it will call the initialize method of the Vehicle class with those default values, which will set the instance variables accordingly.
    end
end

myBike = Bicycle.new
p myBike.class # Bicycle
p myBike.class.superclass # Vehicle
p myBike.class.ancestors # [Bicycle, Purchaseable, Vehicle, Object, Kernel, BasicObject]
p Bicycle < Vehicle # prints true because the Bicycle class is a subclass of the Vehicle class, which means that it inherits from the Vehicle class and has access to all of its methods and instance variables. So when we check if Bicycle is a subclass of Vehicle using the > operator, it will return true because Bicycle is indeed a subclass of Vehicle. Here we are checking the class hierarchy to see if Bicycle is a subclass of Vehicle, and since it is, it will return true. If we were to check if Vehicle is a subclass of Bicycle using Vehicle > Bicycle, it would return false because Vehicle is not a subclass of Bicycle, but rather the other way around.
puts myBike # This is a blue vehicle with 2 wheels and a horn that goes 'Ring ring!' because the Bicycle class inherits from the Vehicle class, so it has access to all of the methods and instance variables defined in the Vehicle class. When we create a new instance of the Bicycle class using Bicycle.new, it will call the initialize method of the Bicycle class, which in turn calls the initialize method of the Vehicle class using super with specific default values for color, wheels, and horn. So when we print myBike, it will call the to_s method defined in the Vehicle class (since Bicycle inherits from Vehicle), which will return a string representation of myBike that reflects those attributes.
puts myBike.is_a? Purchaseable # true
puts myBike.is_a? Vehicle # prints true because myBike is an instance of the Bicycle class, which is a subclass of the Vehicle class. So when we check if myBike is a kind of Vehicle using the is_a? method, it will return true because myBike is indeed a kind of Vehicle due to the inheritance relationship between Bicycle and Vehicle. Here we are checking the type of myBike to see if it is a kind of Vehicle, and since it is, it will return true. If we were to check if myBike is a kind of String using myBike.is_a? String, it would return false because myBike is not a kind of String, but rather a kind of Vehicle (specifically, a Bicycle).
puts myBike.instance_of?(Vehicle) # prints false because myBike is an instance of the Bicycle class, not the Vehicle class. The is_instance_of? method checks if an object is an instance of a specific class, and since myBike is an instance of the Bicycle class, it will return false when we check if it is an instance of the Vehicle class. Here we are checking the exact class of myBike to see if it is an instance of Vehicle, and since it is not (it is an instance of Bicycle), it will return false. If we were to check if myBike is an instance of Bicycle using myBike.is_instance_of? Bicycle, it would return true because myBike is indeed an instance of the Bicycle class.
puts myBike.purchase("Some fake brand")
p Bicycle.ancestors # [Bicycle, Purchaseable, Vehicle, Object, Kernel, BasicObject]

# why the order of the ancestor is good to know is because, when you invoke myBike.purchase, ruby traverses the array in the order looking for the method. So the first ancestor that has the method implemented is what ruby will use. So be careful!

class Tricycle < Vehicle
    prepend Purchaseable # using mixins! but this time, the order of the ancestors will be different

    def initialize(color = "blue", wheels = 3)
        # the super keyword is use to call the method with the same name from the parent class. You can use this on any method in the child class to call the method with the same name from the parent class, and it will execute the code in the parent class method before executing the code in the child class method. 
        super(color, wheels, horn) # this will call the initialize method of the parent class (Vehicle) and pass the color, wheels, and horn arguments to it. This allows us to reuse the code in the parent class to set the instance variables for the Bicycle class, while still allowing us to provide default values for those variables that are specific to bicycles (color: "blue", wheels: 2, horn: "Ring ring!"). So when we create a new instance of the Bicycle class, it will call the initialize method of the Vehicle class with those default values, which will set the instance variables accordingly.
    end
end

myTricycle = Tricycle.new
p myTricycle.class.ancestors # [Purchaseable, Tricycle, Vehicle, Object, Kernel, BasicObject]