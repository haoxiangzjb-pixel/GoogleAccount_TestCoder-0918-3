namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Define an order
struct Order {
    1: i64 order_id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: string status,
    6: i64 created_at
}

// Response structure
struct OrderResponse {
    1: bool success,
    2: string message,
    3: Order order
}

// Request structure for creating an order
struct CreateOrderRequest {
    1: string customer_id,
    2: list<OrderItem> items
}

// Exception for order-related errors
exception OrderException {
    1: string message
}

// The main order service
service OrderService {
    // Create a new order
    OrderResponse create_order(1: CreateOrderRequest request) throws (1: OrderException ex),
    
    // Get an order by ID
    OrderResponse get_order(1: i64 order_id) throws (1: OrderException ex),
    
    // Update order status
    OrderResponse update_order_status(1: i64 order_id, 2: string status) throws (1: OrderException ex),
    
    // Cancel an order
    OrderResponse cancel_order(1: i64 order_id) throws (1: OrderException ex),
    
    // List orders for a customer
    list<Order> get_orders_by_customer(1: string customer_id) throws (1: OrderException ex)
}