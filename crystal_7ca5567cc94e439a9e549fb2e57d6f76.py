class Crystal:
    def __init__(self):
        self._queue = []

    def enqueue(self, item):
        self._queue.append(item)

    def dequeue(self):
        if not self.is_empty():
            return self._queue.pop(0)
        else:
            raise IndexError("dequeue from an empty queue")

    def size(self):
        return len(self._queue)

    def is_empty(self):
        return len(self._queue) == 0
