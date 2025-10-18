namespace java com.example.orderservice
namespace py order_service

struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i64 orderId
}

struct GetOrderRequest {
  1: i64 orderId
}

struct GetOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

struct UpdateOrderStatusRequest {
  1: i64 orderId,
  2: string newStatus
}

struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

service OrderService {
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  GetOrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderNotFoundException notFound),
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request) throws (1: OrderNotFoundException notFound, 2: InvalidOrderException invalid)
}