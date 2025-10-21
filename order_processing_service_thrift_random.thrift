// Order Processing Service Definition in Thrift

namespace java com.example.order
namespace cpp order
namespace py order_service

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
    6: i64 timestamp
}

// Define an exception for order processing
exception OrderException {
    1: string message,
    2: i32 error_code
}

// Define the order processing service
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Get an order by ID
    Order getOrder(1: i64 order_id) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 order_id) throws (1: OrderException ex),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customer_id) throws (1: OrderException ex),
    
    // Process payment for an order
    bool processPayment(1: i64 order_id) throws (1: OrderException ex)
}