# Import the Greeter module
Code.require_file("greeter.ex")

# Use the greet function
IO.puts(Greeter.greet("World"))
IO.puts(Greeter.greet("Elixir"))
IO.puts(Greeter.greet("User"))