class Animal
  def speak
    'Some generic sound'
  end
end

class Dog < Animal
  def speak
    'Woof!'
  end
end

class Cat < Animal
  def speak
    'Meow!'
  end
end

# Exemplo de uso
animals = [Animal.new, Dog.new, Cat.new]
animals.each do |animal|
  puts animal.speak
end
