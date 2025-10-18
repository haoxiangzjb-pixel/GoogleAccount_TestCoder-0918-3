#!/usr/bin/env crystal

# Generate a random filename with .cr extension
require "random"

def generate_random_filename
  chars = ("a".."z").to_a + ("A".."Z").to_a + ("0".."9").to_a
  name = Array.new(10) { chars.sample }.join
  "#{name}.cr"
end

# Define the content of the time program
time_program_content = <<-'CODE'
#!/usr/bin/env crystal

# Output the current time
puts Time.local
CODE

# Generate a random filename and save the program to it
random_filename = generate_random_filename
File.write(random_filename, time_program_content)

puts "Current time: #{Time.local}"
puts "Saved time program to: #{random_filename}"