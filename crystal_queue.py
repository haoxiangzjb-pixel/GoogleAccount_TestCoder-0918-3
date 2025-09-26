import random
import string

class Crystal:
    """
    A class to manage a queue, with methods to add, remove, and view elements.
    It also generates a random name for the queue instance.
    """

    def __init__(self, name=None):
        """
        Initializes the Crystal queue.
        If no name is provided, a random name is generated.
        """
        self.queue = []
        self.name = name if name else self._generate_random_name()

    def _generate_random_name(self):
        """Generates a random string of 10 letters to use as a name."""
        return ''.join(random.choices(string.ascii_letters, k=10))

    def add(self, item):
        """
        Adds an item to the back of the queue.
        """
        self.queue.append(item)
        print(f"Added '{item}' to queue '{self.name}'.")

    def remove(self):
        """
        Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            item = self.queue.pop(0)
            print(f"Removed '{item}' from queue '{self.name}'.")
            return item
        else:
            print(f"Queue '{self.name}' is empty. Nothing to remove.")
            return None

    def view(self):
        """
        Returns the list representing the current queue.
        """
        print(f"Current queue '{self.name}': {self.queue}")
        return self.queue

    def is_empty(self):
        """
        Checks if the queue is empty.
        """
        return len(self.queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.
        """
        return len(self.queue)


# Example usage:
if __name__ == "__main__":
    # Create an instance with a random name
    my_crystal_queue = Crystal()
    print(f"Created queue with random name: {my_crystal_queue.name}")

    my_crystal_queue.add("First Task")
    my_crystal_queue.add("Second Task")
    my_crystal_queue.view()

    my_crystal_queue.remove()
    my_crystal_queue.view()

    # Create an instance with a specific name
    named_crystal_queue = Crystal(name="MyNamedQueue")
    print(f"Created queue with specific name: {named_crystal_queue.name}")