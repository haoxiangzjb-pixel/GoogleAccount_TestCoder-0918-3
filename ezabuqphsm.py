class Crystal:
    """
    A class for managing a queue data structure.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._items = []

    def enqueue(self, item):
        """
        Adds an item to the end of the queue.

        Args:
            item: The item to be added to the queue.
        """
        self._items.append(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item removed from the front of the queue.

        Raises:
            IndexError: If the queue is empty.
        """
        if self.is_empty():
            raise IndexError("dequeue from empty queue")
        return self._items.pop(0)

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return len(self._items) == 0

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The number of items in the queue.
        """
        return len(self._items)

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item at the front of the queue.

        Raises:
            IndexError: If the queue is empty.
        """
        if self.is_empty():
            raise IndexError("peek from empty queue")
        return self._items[0]

    def __str__(self):
        """
        Returns a string representation of the queue.

        Returns:
            A string representation of the queue.
        """
        return f"Crystal Queue({self._items})"


# Example usage:
if __name__ == "__main__":
    q = Crystal()
    print(f"Is queue empty? {q.is_empty()}")  # True

    q.enqueue("alpha")
    q.enqueue("beta")
    q.enqueue("gamma")

    print(f"Queue: {q}")  # Crystal Queue(['alpha', 'beta', 'gamma'])
    print(f"Size: {q.size()}")  # 3
    print(f"Front item (peek): {q.peek()}")  # alpha

    item = q.dequeue()
    print(f"Dequeued item: {item}")  # alpha
    print(f"Queue after dequeue: {q}")  # Crystal Queue(['beta', 'gamma'])
    print(f"New size: {q.size()}")  # 2