class Animal
  def speak
    "Some generic sound"
  end
end

class Dog < Animal
  def speak
    "Woof!"
  end
end

class Cat < Animal
  def speak
    "Meow!"
  end
end

# Exemplo de uso:
animals = [Dog.new, Cat.new, Animal.new]
animals.each { |animal| puts animal.speak }
