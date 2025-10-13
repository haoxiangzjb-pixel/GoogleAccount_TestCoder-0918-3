import queue
import json


class Crystal:
    """
    Класс Crystal для управления очередью.
    Использует внутреннюю очередь FIFO.
    """

    def __init__(self):
        """
        Инициализирует пустую очередь.
        """
        self._queue = queue.Queue()

    def enqueue(self, item):
        """
        Добавляет элемент в конец очереди.

        :param item: Элемент для добавления.
        """
        self._queue.put(item)

    def dequeue(self):
        """
        Удаляет и возвращает элемент из начала очереди.

        :return: Элемент из начала очереди или None, если очередь пуста.
        """
        if not self.is_empty():
            return self._queue.get()
        else:
            return None

    def peek(self):
        """
        Возвращает элемент из начала очереди без его удаления.

        :return: Элемент из начала очереди или None, если очередь пуста.
        """
        if not self.is_empty():
            # Создаем временный список для хранения элементов
            temp_items = []
            # Извлекаем все элементы, кроме первого
            for _ in range(self._queue.qsize() - 1):
                temp_items.append(self._queue.get())
            # Извлекаем первый элемент
            first_item = self._queue.get()
            # Возвращаем первый элемент в очередь
            self._queue.put(first_item)
            # Возвращаем остальные элементы обратно
            for item in temp_items:
                self._queue.put(item)
            return first_item
        else:
            return None

    def is_empty(self):
        """
        Проверяет, пуста ли очередь.

        :return: True, если очередь пуста, иначе False.
        """
        return self._queue.empty()

    def size(self):
        """
        Возвращает размер очереди.

        :return: Количество элементов в очереди.
        """
        return self._queue.qsize()

    def to_json(self):
        """
        Преобразует содержимое очереди в JSON-строку.
        Предполагает, что элементы очереди можно сериализовать в JSON.

        :return: JSON-строка, представляющая очередь.
        """
        # Создаем список элементов из очереди, не изменяя её
        temp_items = []
        for _ in range(self._queue.qsize()):
            temp_items.append(self._queue.get())
        # Восстанавливаем очередь
        for item in temp_items:
            self._queue.put(item)
        # Сериализуем список
        return json.dumps(temp_items)

    @classmethod
    def from_json(cls, json_string):
        """
        Создает новый экземпляр Crystal из JSON-строки.

        :param json_string: JSON-строка, представляющая очередь.
        :return: Новый экземпляр Crystal.
        """
        new_crystal = cls()
        items = json.loads(json_string)
        for item in items:
            new_crystal.enqueue(item)
        return new_crystal
