# Crystal class for managing a queue
class Crystal
  property queue : Array(String | Int32 | Float64 | Bool)

  def initialize
    @queue = [] of String | Int32 | Float64 | Bool
  end

  # Add an item to the end of the queue
  def enqueue(item)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Peek at the first item without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Clear the queue
  def clear
    @queue.clear
  end

  # Display the queue contents
  def display
    puts @queue.inspect
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.enqueue(3)
# queue.display # => ["first", "second", 3]
# puts queue.dequeue # => "first"
# puts queue.size # => 2