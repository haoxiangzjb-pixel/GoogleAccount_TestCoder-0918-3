# A Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 | Bool # Can store different types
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

  # Display the queue contents
  def display
    puts "Queue: [#{@queue.join(", ")}]"
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue(1)
# crystal_queue.enqueue(2)
# crystal_queue.enqueue("hello")
# crystal_queue.display
# puts crystal_queue.dequeue
# crystal_queue.display