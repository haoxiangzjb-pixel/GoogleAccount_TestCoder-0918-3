import queue
import pickle
import os

class Crystal:
    """
    A class to manage a queue and save/load its state to/from a file.
    """

    def __init__(self, filename="crystal_queue.pkl"):
        """
        Initializes the Crystal instance with a queue and a filename.

        Args:
            filename (str): The name of the file to save/load the queue. Defaults to 'crystal_queue.pkl'.
        """
        self.queue = queue.Queue()
        self.filename = filename

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to add to the queue.
        """
        self.queue.put(item)
        print(f"Enqueued: {item}")

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item removed from the queue, or None if the queue is empty.
        """
        if not self.queue.empty():
            item = self.queue.get()
            print(f"Dequeued: {item}")
            return item
        else:
            print("Queue is empty. Cannot dequeue.")
            return None

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item at the front of the queue, or None if the queue is empty.
        """
        if not self.queue.empty():
            # Get the item, put it back, and return it
            item = self.queue.get()
            self.queue.put(item)
            print(f"Peeked: {item}")
            return item
        else:
            print("Queue is empty. Cannot peek.")
            return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        empty = self.queue.empty()
        print(f"Queue is empty: {empty}")
        return empty

    def size(self):
        """
        Returns the number of items currently in the queue.

        Returns:
            The size of the queue.
        """
        size = self.queue.qsize()
        print(f"Queue size: {size}")
        return size

    def save_to_file(self):
        """
        Saves the current state of the queue to the specified file using pickle.
        """
        with open(self.filename, 'wb') as f:
            pickle.dump(list(self.queue.queue), f)
        print(f"Queue saved to {self.filename}")

    def load_from_file(self):
        """
        Loads the queue state from the specified file using pickle.
        This replaces the current contents of the queue.
        """
        if os.path.exists(self.filename):
            with open(self.filename, 'rb') as f:
                items = pickle.load(f)
            # Clear the current queue and load the new items
            self.queue = queue.Queue()
            for item in items:
                self.queue.put(item)
            print(f"Queue loaded from {self.filename}")
        else:
            print(f"File {self.filename} does not exist. Initializing an empty queue.")
