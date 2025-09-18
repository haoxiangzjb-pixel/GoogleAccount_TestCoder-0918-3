#!/usr/bin/env python3

import sys
import os
# Add the current directory to the Python path to find gen-py
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

import logging
from gen_py.order_service import OrderProcessor
from gen_py.order_service.ttypes import *
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer


class OrderHandler:
    def __init__(self):
        self.log = {}
        self.next_order_id = 1

    def createOrder(self, order):
        print(f"Creating order for {order.customer_name}")
        if not order.customer_name or not order.items or order.total_amount <= 0:
            raise InvalidOrderException(message="Invalid order data")

        order.id = self.next_order_id
        order.status = OrderStatus.CREATED
        self.log[order.id] = order
        self.next_order_id += 1
        return order.id

    def getOrder(self, orderId):
        print(f"Retrieving order #{orderId}")
        if orderId not in self.log:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        return self.log[orderId]

    def updateOrderStatus(self, orderId, newStatus):
        print(f"Updating order #{orderId} status to {OrderStatus._VALUES_TO_NAMES[newStatus]}")
        if orderId not in self.log:
            raise OrderNotFoundException(message=f"Order with ID {orderId} not found")
        self.log[orderId].status = newStatus
        return True


if __name__ == '__main__':
    handler = OrderHandler()
    processor = OrderProcessor.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print('Starting the order server...')
    server.serve()
    print('Server stopped.')