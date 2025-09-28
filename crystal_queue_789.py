import queue
import threading
import time

class Crystal:
    """
    A class to manage a queue with thread-safe operations.
    """

    def __init__(self, maxsize=0):
        """
        Initializes the Crystal queue.

        Args:
            maxsize (int, optional): Maximum size of the queue. Defaults to 0 (infinite).
        """
        self._queue = queue.Queue(maxsize=maxsize)
        self._lock = threading.Lock()

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to add.
        """
        self._queue.put(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.
        Blocks if the queue is empty until an item is available.

        Returns:
            The item from the front of the queue.
        """
        return self._queue.get()

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        If the queue is empty, returns None.

        Returns:
            The item at the front, or None if empty.
        """
        with self._lock:
            if not self._queue.empty():
                # Access the underlying list to peek
                return self._queue.queue[0]
            else:
                return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return self._queue.empty()

    def is_full(self):
        """
        Checks if the queue is full.

        Returns:
            True if the queue is full, False otherwise.
        """
        return self._queue.full()

    def size(self):
        """
        Returns the number of items currently in the queue.

        Returns:
            The size of the queue.
        """
        return self._queue.qsize()


# Example usage:
if __name__ == "__main__":
    crystal_queue = Crystal(maxsize=3)

    print("Is empty?", crystal_queue.is_empty())  # True

    crystal_queue.enqueue("First")
    crystal_queue.enqueue("Second")
    crystal_queue.enqueue("Third")

    print("Is full?", crystal_queue.is_full())   # True
    print("Size:", crystal_queue.size())         # 3
    print("Peek:", crystal_queue.peek())         # "First"

    item = crystal_queue.dequeue()
    print("Dequeued:", item)                     # "First"
    print("Size after dequeue:", crystal_queue.size())  # 2