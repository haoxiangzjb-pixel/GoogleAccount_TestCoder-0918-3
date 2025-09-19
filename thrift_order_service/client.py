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

def main():
    # Создаем сокет для подключения к серверу
    transport = TSocket.TSocket('localhost', 9090)
    
    # Используем буферизованный транспорт
    transport = TTransport.TBufferedTransport(transport)
    
    # Используем бинарный протокол
    protocol = TBinaryProtocol.TBinaryProtocol(transport)
    
    # Создаем клиент
    client = OrderService.Client(protocol)
    
    # Открываем соединение
    transport.open()
    
    try:
        # Создаем заказ
        logging.info("Creating order...")
        request = CreateOrderRequest(
            customerName="John Doe",
            items="Laptop, Mouse, Keyboard",
            totalAmount=1200.50
        )
        
        response = client.createOrder(request)
        print(f"Create Order Response: {response}")
        
        order_id = response.orderId
        
        # Получаем заказ
        logging.info("Retrieving order...")
        order = client.getOrder(order_id)
        print(f"Retrieved Order: {order}")
        
        # Обновляем статус заказа
        logging.info("Updating order status...")
        success = client.updateOrderStatus(order_id, "SHIPPED")
        print(f"Update Status Success: {success}")
        
        # Получаем обновленный заказ
        logging.info("Retrieving updated order...")
        updated_order = client.getOrder(order_id)
        print(f"Updated Order: {updated_order}")
        
        # Удаляем заказ
        logging.info("Deleting order...")
        success = client.deleteOrder(order_id)
        print(f"Delete Order Success: {success}")
        
    except OrderException as e:
        print(f"Order Exception: {e.message}")
    except Thrift.TException as e:
        print(f"Thrift Exception: {e.message}")
    finally:
        # Закрываем соединение
        transport.close()

if __name__ == '__main__':
    main()