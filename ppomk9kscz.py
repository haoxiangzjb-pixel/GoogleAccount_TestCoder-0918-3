class Crystal:
    def __init__(self):
        self.queue = []
    
    def enqueue(self, item):
        """Добавляет элемент в конец очереди."""
        self.queue.append(item)
    
    def dequeue(self):
        """Удаляет и возвращает первый элемент очереди."""
        if self.is_empty():
            raise IndexError("Очередь пуста")
        return self.queue.pop(0)
    
    def front(self):
        """Возвращает первый элемент очереди без его удаления."""
        if self.is_empty():
            raise IndexError("Очередь пуста")
        return self.queue[0]
    
    def is_empty(self):
        """Проверяет, пуста ли очередь."""
        return len(self.queue) == 0
    
    def size(self):
        """Возвращает размер очереди."""
        return len(self.queue)
    
    def __str__(self):
        """Строковое представление очереди."""
        return f"Crystal Queue: {self.queue}"