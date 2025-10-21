#!/usr/bin/env python3
import sys
import time
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

# Import the generated modules
sys.path.append('gen-py')
from order_service import OrderService
from order_service.ttypes import *

import random

class OrderServiceHandler:
    def __init__(self):
        self.orders = {}  # In-memory storage for orders
        self.next_order_id = 1

    def createOrder(self, order):
        # Generate a new ID for the order
        order.id = self.next_order_id
        self.next_order_id += 1
        
        # Set creation and update time
        order.created_at = int(time.time())
        order.updated_at = int(time.time())
        
        # Set initial status to PENDING
        if order.status is None:
            order.status = OrderStatus.PENDING
            
        # Add to our in-memory storage
        self.orders[order.id] = order
        
        print(f"Created order with ID: {order.id}")
        return order.id

    def getOrder(self, orderId):
        if orderId not in self.orders:
            raise OrderException(message=f"Order with ID {orderId} not found", code=404)
        return self.orders[orderId]

    def updateOrderStatus(self, orderId, status):
        if orderId not in self.orders:
            raise OrderException(message=f"Order with ID {orderId} not found", code=404)
        
        order = self.orders[orderId]
        order.status = status
        order.updated_at = int(time.time())
        self.orders[orderId] = order
        
        print(f"Updated order {orderId} status to {status}")
        return True

    def cancelOrder(self, orderId):
        if orderId not in self.orders:
            raise OrderException(message=f"Order with ID {orderId} not found", code=404)
        
        order = self.orders[orderId]
        order.status = OrderStatus.CANCELLED
        order.updated_at = int(time.time())
        self.orders[orderId] = order
        
        print(f"Cancelled order {orderId}")
        return True

    def getOrdersByCustomer(self, customerId):
        customer_orders = []
        for order in self.orders.values():
            if order.customer_id == customerId:
                customer_orders.append(order)
        return customer_orders

    def getOrdersByStatus(self, status):
        status_orders = []
        for order in self.orders.values():
            if order.status == status:
                status_orders.append(order)
        return status_orders

    def updateOrder(self, order):
        if order.id not in self.orders:
            raise OrderException(message=f"Order with ID {order.id} not found", code=404)
        
        # Update the order
        order.updated_at = int(time.time())
        self.orders[order.id] = order
        
        print(f"Updated order {order.id}")
        return True

if __name__ == '__main__':
    handler = OrderServiceHandler()
    processor = OrderService.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print('Starting order service server on port 9090...')
    server.serve()
    print('Server has stopped')