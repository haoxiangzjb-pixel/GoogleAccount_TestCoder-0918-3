namespace py order_service

// Типы
struct OrderItem {
    1: i32 product_id,
    2: i32 quantity,
    3: double price,
}

struct Order {
    1: i64 order_id,
    2: list<OrderItem> items,
    3: double total_amount,
    4: string status, // e.g., "PENDING", "CONFIRMED", "SHIPPED", "DELIVERED"
    5: string customer_email,
}

exception InvalidOrderException {
    1: string message,
}

exception OrderNotFoundException {
    1: string message,
}

// Сервис
service OrderService {
    // Создать новый заказ
    Order create_order(1: list<OrderItem> items, 2: string customer_email) throws (1: InvalidOrderException e),

    // Получить информацию о заказе по ID
    Order get_order(1: i64 order_id) throws (1: OrderNotFoundException e),

    // Обновить статус заказа
    void update_order_status(1: i64 order_id, 2: string new_status) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),

    // Подсчитать общую сумму заказа
    double calculate_total(1: list<OrderItem> items),
}