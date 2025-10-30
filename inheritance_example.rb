# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - overriding the parent's speak method
  def speak
    "#{@name} barks loudly!"
  end

  # Inherited method is still available
  def breed_info
    "#{@name} is a #{@breed}"
  end
end

# Another child class to show different override
class Cat < Animal
  def speak
    # Method overriding with different behavior
    "#{@name} meows softly"
  end
end

# Example usage
dog = Dog.new("Buddy", "Golden Retriever")
cat = Cat.new("Whiskers")

puts dog.speak          # Output: Buddy barks loudly!
puts dog.move           # Output: Buddy is moving (inherited method)
puts dog.breed_info     # Output: Buddy is a Golden Retriever
puts cat.speak          # Output: Whiskers meows softly