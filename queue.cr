# A simple Crystal class for managing a queue
class CrystalQueue
  def initialize
    @queue = [] of Int32 | String | Float64 | Nil # Can store different types
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def front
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

  # Display all elements in the queue
  def display
    @queue.each_with_index do |element, index|
      puts "Position #{index}: #{element}"
    end
  end

  # Clear the queue
  def clear
    @queue.clear
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue(10)
# queue.enqueue(20)
# queue.enqueue("hello")
# puts queue.dequeue # => 10
# puts queue.front   # => 20
# puts queue.size    # => 2