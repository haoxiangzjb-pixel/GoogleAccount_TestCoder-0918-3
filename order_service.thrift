namespace java com.example.service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Определение структуры товара в заказе
struct OrderItem {
  1: i64 productId,
  2: string name,
  3: i64 quantity,
  4: double price
}

// Определение исключения
exception OrderNotFoundException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: OrderNotFoundException e),

  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFoundException e),

  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderNotFoundException e)
}