namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 0,
    CONFIRMED = 1,
    PROCESSING = 2,
    SHIPPED = 3,
    DELIVERED = 4,
    CANCELLED = 5
}

// Struct for an order item
struct OrderItem {
    1: required i32 productId,
    2: required string productName,
    3: required i32 quantity,
    4: required double price
}

// Struct for an order
struct Order {
    1: required i64 orderId,
    2: required string customerId,
    3: required list<OrderItem> items,
    4: required double totalAmount,
    5: required string currency,
    6: required string shippingAddress,
    7: required OrderStatus status,
    8: required i64 createdAt,
    9: optional i64 updatedAt
}

// Exception for order-related errors
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

// Service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderNotFoundException e),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerId),
    
    // Get all orders with a specific status
    list<Order> getOrdersByStatus(1: OrderStatus status),
    
    // Delete an order
    bool deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}