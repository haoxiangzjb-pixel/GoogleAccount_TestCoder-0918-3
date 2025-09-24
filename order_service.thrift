namespace py order_service
namespace java com.example.order

// Определение типа данных для элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required string name,
    3: required i32 quantity,
    4: required double price
}

// Определение типа данных для заказа
struct Order {
    1: required i64 id,
    2: required list<OrderItem> items,
    3: required double totalAmount,
    4: required string status
}

// Определение исключения для ошибок, связанных с заказом
exception OrderNotFound {
    1: string message
}

// Определение сервиса
service OrderService {
    // Метод для получения заказа по ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFound notFound),

    // Метод для создания нового заказа
    i64 createOrder(1: list<OrderItem> items),

    // Метод для обновления статуса заказа
    void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFound notFound)
}