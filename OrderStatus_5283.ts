/**
 * 枚举表示订单的不同状态。
 */
export enum OrderStatus {
  /**
   * 订单已创建，等待付款。
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',

  /**
   * 付款已处理，订单已确认。
   */
  CONFIRMED = 'CONFIRMED',

  /**
   * 订单正在准备中。
   */
  PREPARING = 'PREPARING',

  /**
   * 订单已发货。
   */
  SHIPPED = 'SHIPPED',

  /**
   * 订单已送达。
   */
  DELIVERED = 'DELIVERED',

  /**
   * 订单已取消。
   */
  CANCELLED = 'CANCELLED',

  /**
   * 订单已退款。
   */
  REFUNDED = 'REFUNDED',
}