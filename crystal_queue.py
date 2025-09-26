import queue
import threading
import time

class Crystal:
    """
    Класс Crystal для управления очередью.
    Предоставляет потокобезопасный интерфейс для добавления и извлечения элементов.
    """

    def __init__(self, maxsize=0):
        """
        Инициализирует новую очередь Crystal.

        :param maxsize: Максимальный размер очереди. 0 означает неограниченную очередь.
        """
        self._queue = queue.Queue(maxsize=maxsize)
        self._lock = threading.Lock()

    def enqueue(self, item):
        """
        Добавляет элемент в конец очереди.

        :param item: Элемент для добавления.
        """
        self._queue.put(item)

    def dequeue(self):
        """
        Удаляет и возвращает элемент из начала очереди.
        Если очередь пуста, блокирует поток до появления элемента.

        :return: Элемент из начала очереди.
        :raises: queue.Empty, если очередь пуста и таймаут истек.
        """
        return self._queue.get()

    def is_empty(self):
        """
        Проверяет, пуста ли очередь.

        :return: True, если очередь пуста, иначе False.
        """
        return self._queue.empty()

    def is_full(self):
        """
        Проверяет, заполнена ли очередь.

        :return: True, если очередь заполнена, иначе False.
        """
        return self._queue.full()

    def size(self):
        """
        Возвращает текущее количество элементов в очереди.

        :return: Количество элементов в очереди.
        """
        return self._queue.qsize()

    def peek(self):
        """
        Возвращает элемент из начала очереди, не удаляя его.
        Этот метод не является атомарным и может быть небезопасным в многопоточной среде.

        :return: Элемент из начала очереди или None, если очередь пуста.
        """
        if not self.is_empty():
            # Используем _get() внутреннего хранилища, что не является потокобезопасным
            # и может привести к непредсказуемому поведению.
            # В реальных приложениях этот метод часто не реализуется.
            with self._lock:
                if not self._queue.empty():
                    # Получаем первый элемент, не удаляя его.
                    # Это может быть небезопасно, так как между проверкой и доступом
                    # другой поток может изменить очередь.
                    temp_list = list(self._queue.queue)
                    if temp_list:
                        return temp_list[0]
        return None


# Пример использования
if __name__ == "__main__":
    crystal_q = Crystal(maxsize=5)

    # Добавление элементов
    crystal_q.enqueue("first")
    crystal_q.enqueue("second")
    crystal_q.enqueue("third")

    print(f"Размер очереди: {crystal_q.size()}")  # Размер очереди: 3
    print(f"Первый элемент (peek): {crystal_q.peek()}")  # Первый элемент (peek): first

    # Извлечение элементов
    item = crystal_q.dequeue()
    print(f"Извлечен элемент: {item}")  # Извлечен элемент: first

    print(f"Размер очереди после извлечения: {crystal_q.size()}")  # Размер очереди после извлечения: 2
    print(f"Очередь пуста? {crystal_q.is_empty()}")  # Очередь пуста? False
    print(f"Очередь полна? {crystal_q.is_full()}")  # Очередь полна? False
