namespace py order_service
namespace java order_service

enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    SHIPPED = 3,
    DELIVERED = 4,
    CANCELLED = 5
}

struct Order {
    1: i64 id,
    2: string customer_name,
    3: string customer_email,
    4: list<string> items,
    5: double total_amount,
    6: OrderStatus status = OrderStatus.PENDING,
    7: i64 created_at
}

exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

service OrderService {
    Order create_order(1: Order order) throws (1: InvalidOrderException ex),
    Order get_order(1: i64 order_id) throws (1: OrderNotFoundException ex),
    void update_order_status(1: i64 order_id, 2: OrderStatus new_status) throws (1: OrderNotFoundException ex, 2: InvalidOrderException ex),
    bool cancel_order(1: i64 order_id) throws (1: OrderNotFoundException ex)
}