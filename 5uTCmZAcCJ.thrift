namespace java com.example.order
namespace py order_service

// Статус заказа
enum OrderStatus {
  CREATED = 1,
  PAID = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Элемент заказа
struct OrderItem {
  1: string productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Заказ
struct Order {
  1: string orderId,
  2: string userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: i64 createdAt,
  7: optional string deliveryAddress
}

// Запрос на создание заказа
struct CreateOrderRequest {
  1: string userId,
  2: list<OrderItem> items,
  3: string deliveryAddress
}

// Ответ на создание заказа
struct CreateOrderResponse {
  1: bool success,
  2: optional string errorMessage,
  3: optional Order order
}

// Запрос на получение заказа
struct GetOrderRequest {
  1: string orderId
}

// Запрос на обновление статуса заказа
struct UpdateOrderStatusRequest {
  1: string orderId,
  2: OrderStatus newStatus
}

// Ответ на обновление статуса заказа
struct UpdateOrderStatusResponse {
  1: bool success,
  2: optional string errorMessage,
  3: optional Order updatedOrder
}

// Сервис обработки заказов
service OrderService {
  // Создать новый заказ
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  
  // Получить информацию о заказе
  Order getOrder(1: GetOrderRequest request),
  
  // Обновить статус заказа
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request),
  
  // Получить все заказы пользователя
  list<Order> getUserOrders(1: string userId)
}