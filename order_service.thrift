namespace py order_service
namespace java order_service

// Типы ошибок
exception InvalidOrderException {
  1: string message
}

exception OrderNotFoundException {
  1: string message
}

// Перечисление статуса заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  SHIPPED = 2,
  DELIVERED = 3,
  CANCELLED = 4
}

// Структура заказа
struct Order {
  1: i64 id,
  2: string customer_name,
  3: string customer_email,
  4: list<OrderItem> items,
  5: double total_amount,
  6: OrderStatus status = OrderStatus.PENDING,
  7: string created_at
}

// Структура элемента заказа
struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Сервис обработки заказов
service OrderService {
  // Создать новый заказ
  i64 createOrder(1: Order order) throws (1: InvalidOrderException ex),

  // Получить информацию о заказе по ID
  Order getOrder(1: i64 id) throws (1: OrderNotFoundException ex),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 id, 2: OrderStatus status) throws (1: OrderNotFoundException ex),

  // Отменить заказ
  void cancelOrder(1: i64 id) throws (1: OrderNotFoundException ex)
}