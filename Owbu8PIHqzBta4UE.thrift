namespace java com.example.orderservice
namespace py order_service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Определение элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Определение исключения
exception OrderException {
  1: string message
}

// Определение сервиса для обработки заказов
service OrderService {
  // Создать новый заказ
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderException ex),
  
  // Удалить заказ
  void deleteOrder(1: i64 orderId) throws (1: OrderException ex)
}