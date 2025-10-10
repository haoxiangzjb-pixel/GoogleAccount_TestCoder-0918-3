namespace py order_service

// Определение структуры для элемента заказа
struct OrderItem {
    1: i64 product_id,
    2: i32 quantity,
    3: double price
}

// Определение структуры для заказа
struct Order {
    1: i64 order_id,
    2: list<OrderItem> items,
    3: string customer_name,
    4: string customer_email,
    5: double total_amount,
    6: string status
}

// Определение исключения для случая, если заказ не найден
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Метод для создания нового заказа
    i64 createOrder(1: list<OrderItem> items, 2: string customer_name, 3: string customer_email) throws (1: OrderNotFoundException not_found),

    // Метод для получения информации о заказе по его ID
    Order getOrder(1: i64 order_id) throws (1: OrderNotFoundException not_found),

    // Метод для обновления статуса заказа
    void updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderNotFoundException not_found)
}