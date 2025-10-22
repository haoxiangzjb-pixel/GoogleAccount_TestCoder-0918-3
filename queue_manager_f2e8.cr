# A Crystal class for managing a queue
class QueueManager(T)
  def initialize
    @queue = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(element : T)
    @queue.push(element)
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @queue.empty? ? nil : @queue.shift
  end

  # Return the front element without removing it
  def front : T?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear the queue
  def clear : Nil
    @queue.clear
  end

  # Display the queue contents
  def to_s : String
    @queue.to_s
  end
end

# Example usage:
# queue = QueueManager(Int32).new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.to_s           # => [1, 2, 3]
# puts queue.dequeue        # => 1
# puts queue.front          # => 2
# puts queue.size           # => 2