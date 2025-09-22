// 定义订单状态枚举
enum OrderStatus {
    Pending = 'pending',        // 待处理
    Processing = 'processing',  // 处理中
    Shipped = 'shipped',        // 已发货
    Delivered = 'delivered',    // 已送达
    Cancelled = 'cancelled',    // 已取消
}

export default OrderStatus;