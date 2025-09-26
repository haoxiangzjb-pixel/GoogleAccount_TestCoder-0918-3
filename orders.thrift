namespace py orders_service
namespace java com.example.orders

// Определение структуры заказа
struct Order {
    1: i64 id,
    2: string customer_name,
    3: list<string> items,
    4: double total_amount,
    5: i32 status, // 0 - новый, 1 - обработан, 2 - отправлен
}

// Определение исключения
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Метод для создания нового заказа
    i64 createOrder(1: string customer_name, 2: list<string> items, 3: double total_amount),

    // Метод для получения информации о заказе по ID
    Order getOrder(1: i64 id) throws (1: OrderNotFoundException not_found),

    // Метод для обновления статуса заказа
    void updateOrderStatus(1: i64 id, 2: i32 status) throws (1: OrderNotFoundException not_found),

    // Метод для получения списка всех заказов
    list<Order> getAllOrders(),
}