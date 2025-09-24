namespace py order_service
namespace java order_service

// Определение типа данных для элемента заказа
struct OrderItem {
    1: i32 product_id,
    2: i32 quantity,
    3: double price
}

// Определение типа данных для заказа
struct Order {
    1: i64 order_id,
    2: string customer_name,
    3: list<OrderItem> items,
    4: double total_amount,
    5: string status
}

// Определение исключения
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Создать новый заказ
    Order createOrder(1: string customer_name, 2: list<OrderItem> items) throws (1: OrderNotFoundException e),

    // Получить заказ по ID
    Order getOrder(1: i64 order_id) throws (1: OrderNotFoundException e),

    // Обновить статус заказа
    void updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderNotFoundException e),

    // Удалить заказ
    void deleteOrder(1: i64 order_id) throws (1: OrderNotFoundException e)
}