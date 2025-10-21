namespace java com.example.orderservice
namespace cpp order_service
namespace py order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    SHIPPED = 3,
    DELIVERED = 4,
    CANCELLED = 5
}

// Structure for items in an order
struct Item {
    1: i32 id,
    2: string name,
    3: i32 quantity,
    4: double price
}

// Structure for an order
struct Order {
    1: i64 id,
    2: string customer_id,
    3: list<Item> items,
    4: double total_amount,
    5: OrderStatus status,
    6: i64 created_at,
    7: i64 updated_at
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 code
}

// Main order service
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderException ex),
    
    // Get all orders with a specific status
    list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex),
    
    // Update an existing order
    bool updateOrder(1: Order order) throws (1: OrderException ex)
}