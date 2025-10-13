// order_service_definition.thrift

namespace py orderservice
namespace java com.example.orderservice

// Определение статуса заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  SHIPPED = 2
}

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string product_name,
  3: i32 quantity,
  4: OrderStatus status
}

// Определение исключения
exception OrderNotFoundException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  i64 create_order(1: string product_name, 2: i32 quantity) throws (1: OrderNotFoundException e),

  // Получить информацию о заказе по ID
  Order get_order(1: i64 order_id) throws (1: OrderNotFoundException e),

  // Обновить статус заказа
  void update_order_status(1: i64 order_id, 2: OrderStatus new_status) throws (1: OrderNotFoundException e)
}