# This is a sample Crystal application using Shards package manager
# To run this application:
# 1. Install dependencies: shards install
# 2. Run the application: crystal run src/main.cr
# Or build and run: shards build && ./bin/crystal_app

puts "Hello, Crystal with Shards!"
puts "This application demonstrates using the Shards package manager."

# Example of how you would require a shard once added to shard.yml
# require "some_shard"

# A simple example function
def example_function(name : String)
  "Hello #{name} from Crystal!"
end

puts example_function("Developer")

# Example of using Crystal's standard library
require "json"

data = {
  "project" => "crystal_app",
  "using_shards" => true,
  "language" => "Crystal"
}

puts "Project info as JSON: #{data.to_json}"