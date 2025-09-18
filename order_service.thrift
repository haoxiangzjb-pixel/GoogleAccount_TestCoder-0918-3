namespace py order_service

enum OrderStatus {
  CREATED = 1,
  PAID = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

exception InvalidOrderException {
  1: string message
}

exception OrderNotFoundException {
  1: string message
}

struct Order {
  1: i64 id,
  2: string customer_name,
  3: list<string> items,
  4: double total_amount,
  5: OrderStatus status
}

service OrderProcessor {
  i64 createOrder(1: Order order) throws (1: InvalidOrderException ex),
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException ex),
  bool updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderNotFoundException ex)
}