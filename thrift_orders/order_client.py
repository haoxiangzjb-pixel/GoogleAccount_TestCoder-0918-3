#!/usr/bin/env python3

import sys
sys.path.append('gen-py')

from orders import OrderService
from orders.ttypes import *

from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol

import logging
logging.basicConfig(level=logging.INFO)

def main():
    # Создаем соединение с сервером
    transport = TSocket.TSocket('127.0.0.1', 9090)
    transport = TTransport.TBufferedTransport(transport)
    protocol = TBinaryProtocol.TBinaryProtocol(transport)
    client = OrderService.Client(protocol)
    
    # Открываем соединение
    transport.open()
    
    try:
        # Создаем заказ
        request = CreateOrderRequest(
            customerName="John Doe",
            items=["Item1", "Item2", "Item3"],
            totalAmount=100.50
        )
        
        logging.info("Creating order...")
        response = client.createOrder(request)
        logging.info(f"Create order response: {response}")
        
        # Получаем созданный заказ
        logging.info("Getting order...")
        order = client.getOrder(response.orderId)
        logging.info(f"Retrieved order: {order}")
        
        # Обновляем статус заказа
        logging.info("Updating order status...")
        success = client.updateOrderStatus(order.id, "SHIPPED")
        logging.info(f"Update status success: {success}")
        
        # Проверяем обновленный заказ
        logging.info("Getting updated order...")
        updated_order = client.getOrder(order.id)
        logging.info(f"Updated order: {updated_order}")
        
        # Удаляем заказ
        logging.info("Deleting order...")
        deleted = client.deleteOrder(order.id)
        logging.info(f"Delete order success: {deleted}")
        
    except OrderException as e:
        logging.error(f"OrderException: {e.code} - {e.message}")
    except Thrift.TException as e:
        logging.error(f"Thrift exception: {e.message}")
    finally:
        # Закрываем соединение
        transport.close()

if __name__ == '__main__':
    main()