namespace py order_service

// Структура заказа
struct Order {
  1: i32 id,
  2: string customer_name,
  3: list<string> items,
  4: double total_amount,
  5: string status,
}

// Структура для создания нового заказа
struct NewOrder {
  1: string customer_name,
  2: list<string> items,
  3: double total_amount,
}

// Исключение для обработки ошибок
exception OrderException {
  1: i32 error_code,
  2: string message,
}

// Сервис обработки заказов
service OrderService {
  // Создание нового заказа
  i32 createOrder(1: NewOrder order) throws (1: OrderException ex),
  
  // Получение заказа по ID
  Order getOrder(1: i32 id) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  bool updateOrderStatus(1: i32 id, 2: string status) throws (1: OrderException ex),
  
  // Получение всех заказов
  list<Order> getAllOrders(),
  
  // Удаление заказа
  bool deleteOrder(1: i32 id) throws (1: OrderException ex),
}