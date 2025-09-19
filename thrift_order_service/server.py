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

class OrderHandler:
    def __init__(self):
        self.orders = {}
        self.next_order_id = 1
        logging.info("OrderHandler initialized")

    def createOrder(self, request):
        logging.info(f"Creating order for {request.customerName}")
        order_id = self.next_order_id
        self.next_order_id += 1
        
        order = Order(
            orderId=order_id,
            customerName=request.customerName,
            items=request.items,
            totalAmount=request.totalAmount,
            status="CREATED"
        )
        
        self.orders[order_id] = order
        
        response = CreateOrderResponse(
            success=True,
            message=f"Order {order_id} created successfully",
            orderId=order_id
        )
        logging.info(f"Order {order_id} created successfully")
        return response

    def getOrder(self, orderId):
        logging.info(f"Retrieving order {orderId}")
        if orderId not in self.orders:
            raise OrderException(message=f"Order {orderId} not found")
        
        return self.orders[orderId]

    def updateOrderStatus(self, orderId, status):
        logging.info(f"Updating status for order {orderId} to {status}")
        if orderId not in self.orders:
            raise OrderException(message=f"Order {orderId} not found")
            
        self.orders[orderId].status = status
        logging.info(f"Status for order {orderId} updated to {status}")
        return True

    def deleteOrder(self, orderId):
        logging.info(f"Deleting order {orderId}")
        if orderId not in self.orders:
            raise OrderException(message=f"Order {orderId} not found")
            
        del self.orders[orderId]
        logging.info(f"Order {orderId} deleted")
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