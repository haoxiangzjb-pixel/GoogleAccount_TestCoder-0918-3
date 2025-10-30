# Parent class
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        return f"{self.name} makes a sound"

    def move(self):
        return f"{self.name} is moving"

# Child class that inherits from Animal
class Dog(Animal):
    def __init__(self, name, breed):
        super().__init__(name)  # Call parent's __init__ method
        self.breed = breed

    # Method overriding - overriding the parent's speak method
    def speak(self):
        return f"{self.name} barks loudly!"

    # Additional method specific to Dog
    def breed_info(self):
        return f"{self.name} is a {self.breed}"

# Another child class to show different override
class Cat(Animal):
    def speak(self):
        # Method overriding with different behavior
        return f"{self.name} meows softly"

# Example usage
dog = Dog("Buddy", "Golden Retriever")
cat = Cat("Whiskers")

print(dog.speak())        # Output: Buddy barks loudly!
print(dog.move())         # Output: Buddy is moving (inherited method)
print(dog.breed_info())   # Output: Buddy is a Golden Retriever
print(cat.speak())        # Output: Whiskers meows softly