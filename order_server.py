#!/usr/bin/env python3

import sys
import glob
sys.path.append('gen-py')

from order_service import OrderService
from order_service.ttypes import *

from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

import logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

class OrderHandler:
    def __init__(self):
        self.orders = {}
        self.next_id = 1
        logger.info("OrderHandler initialized")

    def createOrder(self, order):
        logger.info(f"Creating order for customer: {order.customer_name}")
        new_order = Order(
            id=self.next_id,
            customer_name=order.customer_name,
            items=order.items,
            total_amount=order.total_amount,
            status="created"
        )
        self.orders[self.next_id] = new_order
        order_id = self.next_id
        self.next_id += 1
        logger.info(f"Order created with ID: {order_id}")
        return order_id

    def getOrder(self, id):
        logger.info(f"Retrieving order with ID: {id}")
        if id not in self.orders:
            raise OrderException(error_code=404, message=f"Order with ID {id} not found")
        return self.orders[id]

    def updateOrderStatus(self, id, status):
        logger.info(f"Updating order {id} status to: {status}")
        if id not in self.orders:
            raise OrderException(error_code=404, message=f"Order with ID {id} not found")
        self.orders[id].status = status
        return True

    def getAllOrders(self):
        logger.info("Retrieving all orders")
        return list(self.orders.values())

    def deleteOrder(self, id):
        logger.info(f"Deleting order with ID: {id}")
        if id not in self.orders:
            raise OrderException(error_code=404, message=f"Order with ID {id} not found")
        del self.orders[id]
        return True

if __name__ == '__main__':
    handler = OrderHandler()
    processor = OrderService.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)
    
    logger.info("Starting the order service server on port 9090...")
    server.serve()