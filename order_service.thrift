namespace java com.example.order

// Определение типа структуры для элемента заказа
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: i32 quantity,
  4: double price
}

// Определение типа структуры для заказа
struct Order {
  1: i64 orderId,
  2: list<OrderItem> items,
  3: double totalAmount,
  4: string status
}

// Определение исключения для ошибок валидации
exception ValidationException {
  1: string reason
}

// Определение сервиса
service OrderService {
  // Метод для создания нового заказа
  // Возвращает ID созданного заказа
  i64 createOrder(1: list<OrderItem> orderItems) throws (1: ValidationException validationException),

  // Метод для получения информации о заказе по его ID
  Order getOrder(1: i64 orderId) throws (1: ValidationException validationException),

  // Метод для обновления статуса заказа
  void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: ValidationException validationException)
}