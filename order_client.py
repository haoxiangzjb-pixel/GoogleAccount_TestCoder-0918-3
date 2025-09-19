#!/usr/bin/env python3

import sys
sys.path.append('gen-py')

from order_service import OrderService
from order_service.ttypes import *

from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol

import logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def main():
    # Создаем соединение с сервером
    transport = TSocket.TSocket('127.0.0.1', 9090)
    transport = TTransport.TBufferedTransport(transport)
    protocol = TBinaryProtocol.TBinaryProtocol(transport)
    client = OrderService.Client(protocol)
    
    try:
        # Открываем соединение
        transport.open()
        logger.info("Connected to order service")
        
        # Создаем новый заказ
        logger.info("Creating new order")
        new_order = NewOrder(
            customer_name="John Doe",
            items=["Pizza", "Coke"],
            total_amount=15.50
        )
        order_id = client.createOrder(new_order)
        print(f"Created order with ID: {order_id}")
        
        # Получаем заказ по ID
        logger.info(f"Retrieving order {order_id}")
        order = client.getOrder(order_id)
        print(f"Retrieved order: {order}")
        
        # Обновляем статус заказа
        logger.info(f"Updating order {order_id} status")
        client.updateOrderStatus(order_id, "processing")
        updated_order = client.getOrder(order_id)
        print(f"Updated order status: {updated_order.status}")
        
        # Создаем еще один заказ
        logger.info("Creating second order")
        new_order2 = NewOrder(
            customer_name="Jane Smith",
            items=["Burger", "Fries", "Milkshake"],
            total_amount=22.75
        )
        order_id2 = client.createOrder(new_order2)
        print(f"Created second order with ID: {order_id2}")
        
        # Получаем все заказы
        logger.info("Retrieving all orders")
        all_orders = client.getAllOrders()
        print(f"Total orders: {len(all_orders)}")
        for o in all_orders:
            print(f"  Order {o.id}: {o.customer_name} - {o.status}")
        
        # Удаляем первый заказ
        logger.info(f"Deleting order {order_id}")
        result = client.deleteOrder(order_id)
        print(f"Order {order_id} deleted: {result}")
        
        # Проверяем, что заказ удален
        try:
            deleted_order = client.getOrder(order_id)
            print(f"ERROR: Order {order_id} should have been deleted!")
        except OrderException as e:
            print(f"Expected error when retrieving deleted order: {e.message}")
            
        # Получаем все заказы после удаления
        logger.info("Retrieving all orders after deletion")
        all_orders = client.getAllOrders()
        print(f"Total orders after deletion: {len(all_orders)}")
        for o in all_orders:
            print(f"  Order {o.id}: {o.customer_name} - {o.status}")
            
    except OrderException as e:
        print(f"OrderException: {e.error_code} - {e.message}")
    except Thrift.TException as tx:
        print(f"Thrift exception: {tx.message}")
    finally:
        # Закрываем соединение
        transport.close()
        logger.info("Connection closed")

if __name__ == '__main__':
    main()