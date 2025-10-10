class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        self._queue = []

    def add(self, item):
        """Add an item to the end of the queue."""
        self._queue.append(item)

    def remove(self):
        """Remove and return the item from the front of the queue."""
        if not self.is_empty():
            return self._queue.pop(0)
        else:
            raise IndexError("remove from empty queue")

    def peek(self):
        """Return the item at the front of the queue without removing it."""
        if not self.is_empty():
            return self._queue[0]
        else:
            raise IndexError("peek from empty queue")

    def is_empty(self):
        """Check if the queue is empty."""
        return len(self._queue) == 0

    def size(self):
        """Return the number of items in the queue."""
        return len(self._queue)
