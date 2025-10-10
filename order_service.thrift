namespace py order_service
namespace java order.service

// Типы данных
struct Order {
  1: i64 id,
  2: string customer_name,
  3: string address,
  4: list<OrderItem> items,
  5: double total_amount,
  6: string status = "PENDING"
}

struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

exception OrderNotFoundException {
  1: string message
}

// Сервис
service OrderService {
  // Создать новый заказ
  Order create_order(1: Order order),

  // Получить заказ по ID
  Order get_order(1: i64 id) throws (1: OrderNotFoundException not_found),

  // Обновить статус заказа
  bool update_status(1: i64 id, 2: string new_status) throws (1: OrderNotFoundException not_found),

  // Получить все заказы
  list<Order> get_all_orders()
}