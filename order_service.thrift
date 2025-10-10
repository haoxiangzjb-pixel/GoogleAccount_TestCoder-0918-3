namespace java com.example.order

// Определение типа структуры для элемента заказа
struct OrderItem {
  1: i32 productId,
  2: i32 quantity,
  3: double price
}

// Определение типа структуры для заказа
struct Order {
  1: i64 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: double totalAmount
}

// Определение исключения для ошибок валидации
exception ValidationException {
  1: string reason
}

// Определение сервиса
service OrderService {
  // Метод для создания заказа
  // Может выбросить ValidationException, если заказ невалиден
  bool createOrder(1: Order order) throws (1: ValidationException validationException);

  // Метод для получения информации о заказе по ID
  Order getOrder(1: i64 orderId) throws (1: ValidationException validationException);
}