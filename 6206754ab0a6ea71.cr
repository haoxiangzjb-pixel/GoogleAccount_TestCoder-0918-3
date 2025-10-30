# Random Crystal file generated with Shards support

class RandomExample
  def self.greet(name)
    "Hello \#{name} from random file \#{__FILE__}!"
  end
end

puts RandomExample.greet("Crystal Developer")

