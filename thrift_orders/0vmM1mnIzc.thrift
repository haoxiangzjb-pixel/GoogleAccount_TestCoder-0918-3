namespace java com.example.orders
namespace py orders

// Структура для представления заказа
struct Order {
  1: i32 id,
  2: string customerName,
  3: list<string> items,
  4: double totalAmount,
  5: string status,
}

// Структура для запроса создания заказа
struct CreateOrderRequest {
  1: string customerName,
  2: list<string> items,
  3: double totalAmount,
}

// Структура для ответа на запрос создания заказа
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i32 orderId,
}

// Исключение для обработки ошибок
exception OrderException {
  1: i32 code,
  2: string message,
}

// Сервис для обработки заказов
service OrderService {
  // Создание нового заказа
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Получение заказа по ID
  Order getOrder(1: i32 orderId) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  bool updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderException ex),
  
  // Удаление заказа
  bool deleteOrder(1: i32 orderId) throws (1: OrderException ex),
}