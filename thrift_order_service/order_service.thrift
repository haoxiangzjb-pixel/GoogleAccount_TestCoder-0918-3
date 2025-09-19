namespace java com.example.orderservice
namespace py order_service

// Структура заказа
struct Order {
  1: i64 orderId,
  2: string customerName,
  3: string items,
  4: double totalAmount,
  5: string status,
}

// Структура для запроса создания заказа
struct CreateOrderRequest {
  1: string customerName,
  2: string items,
  3: double totalAmount,
}

// Структура для ответа на создание заказа
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i64 orderId,
}

// Исключение для обработки ошибок
exception OrderException {
  1: string message,
}

// Сервис для обработки заказов
service OrderService {
  // Создание нового заказа
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Получение информации о заказе по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Удаление заказа
  bool deleteOrder(1: i64 orderId) throws (1: OrderException ex),
}