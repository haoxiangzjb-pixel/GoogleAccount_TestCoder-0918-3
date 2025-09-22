class Person\n  attr_accessor :name, :age\n  \n  def initialize(name, age)\n    @name = name\n    @age = age\n  end\n  \n  def to_s\n    "Person: #{@name}, Age: #{@age}"\n  end\nend
