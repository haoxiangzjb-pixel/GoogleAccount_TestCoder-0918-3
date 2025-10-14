class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._queue = []

    def enqueue(self, item):
        """
        Adds an item to the end of the queue.

        Args:
            item: The item to be added.
        """
        self._queue.append(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue.pop(0)
        return None

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
        return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The size of the queue.
        """
        return len(self._queue)


# Example usage:
if __name__ == "__main__":
    my_crystal = Crystal()
    my_crystal.enqueue("First")
    my_crystal.enqueue("Second")
    print(f"Size: {my_crystal.size()}")  # Size: 2
    print(f"Peek: {my_crystal.peek()}")  # Peek: First
    print(f"Dequeue: {my_crystal.dequeue()}")  # Dequeue: First
    print(f"Dequeue: {my_crystal.dequeue()}")  # Dequeue: Second
    print(f"Dequeue (empty): {my_crystal.dequeue()}")  # Dequeue (empty): None