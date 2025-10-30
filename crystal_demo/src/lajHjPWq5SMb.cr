require "http_client"
require "json"

# A simple example of using Crystal with external dependencies
class RandomCrystalDemo
  def self.run
    puts "Hello from Crystal with Shards!"
    
    # Example of using the HTTP client dependency
    begin
      client = HTTP::Client.new("httpbin.org")
      response = client.get("/json")
      
      if response.success?
        json_data = JSON.parse(response.body)
        puts "Retrieved JSON data: #{json_data}"
      else
        puts "Request failed with status: #{response.status_code}"
      end
    rescue ex : Exception
      puts "Error making request: #{ex.message}"
    end
    
    # Example of using JSON dependency to create some data
    data = {
      "message" => "This is a Crystal program using Shards",
      "random_id" => Time.utc.to_s,
      "dependencies_used" => ["http_client", "json"]
    }
    
    puts "Generated JSON: #{data.to_json}"
  end
end

# Run the demo
RandomCrystalDemo.run