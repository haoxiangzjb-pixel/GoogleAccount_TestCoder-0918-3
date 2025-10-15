namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for customer information
struct Customer {
    1: i32 id,
    2: string name,
    3: string email,
    4: string address
}

// Struct for item in order
struct Item {
    1: i32 id,
    2: string name,
    3: double price,
    4: i32 quantity
}

// Struct for order
struct Order {
    1: i32 id,
    2: Customer customer,
    3: list<Item> items,
    4: double total_amount,
    5: OrderStatus status,
    6: string created_at,
    7: string updated_at
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 code
}

// Service definition
service OrderService {
    // Create a new order
    i32 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrder(1: i32 orderId) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i32 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Cancel order
    bool cancelOrder(1: i32 orderId) throws (1: OrderException ex),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: i32 customerId) throws (1: OrderException ex),
    
    // List all orders
    list<Order> getAllOrders() throws (1: OrderException ex)
}