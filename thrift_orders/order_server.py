#!/usr/bin/env python3

import sys
sys.path.append('gen-py')

from orders import OrderService
from orders.ttypes import *

from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

import logging
logging.basicConfig(level=logging.INFO)

class OrderHandler:
    def __init__(self):
        self.orders = {}
        self.next_id = 1

    def createOrder(self, request):
        logging.info(f"Creating order for {request.customerName}")
        order_id = self.next_id
        self.next_id += 1
        
        order = Order(
            id=order_id,
            customerName=request.customerName,
            items=request.items,
            totalAmount=request.totalAmount,
            status="CREATED"
        )
        
        self.orders[order_id] = order
        
        response = CreateOrderResponse(
            success=True,
            message="Order created successfully",
            orderId=order_id
        )
        
        return response

    def getOrder(self, orderId):
        logging.info(f"Getting order {orderId}")
        if orderId not in self.orders:
            raise OrderException(code=404, message=f"Order {orderId} not found")
        
        return self.orders[orderId]

    def updateOrderStatus(self, orderId, status):
        logging.info(f"Updating order {orderId} status to {status}")
        if orderId not in self.orders:
            raise OrderException(code=404, message=f"Order {orderId} not found")
        
        self.orders[orderId].status = status
        return True

    def deleteOrder(self, orderId):
        logging.info(f"Deleting order {orderId}")
        if orderId not in self.orders:
            raise OrderException(code=404, message=f"Order {orderId} not found")
        
        del self.orders[orderId]
        return True

if __name__ == '__main__':
    handler = OrderHandler()
    processor = OrderService.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)
    
    logging.info("Starting Thrift Order Service server on port 9090...")
    server.serve()