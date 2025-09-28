from collections import deque

class Crystal:
    """
    A class to manage a queue using collections.deque for efficient operations.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._queue = deque()

    def enqueue(self, item):
        """
        Adds an item to the rear of the queue.

        Args:
            item: The item to be added to the queue.
        """
        self._queue.append(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue.

        Raises:
            IndexError: If the queue is empty when attempting to dequeue.
        """
        if self.is_empty():
            raise IndexError("dequeue from an empty queue")
        return self._queue.popleft()

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the size of the queue.

        Returns:
            The number of items in the queue.
        """
        return len(self._queue)
