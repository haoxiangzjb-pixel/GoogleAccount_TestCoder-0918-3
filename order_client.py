#!/usr/bin/env python3

import sys
import os
# Add the current directory to the Python path to find gen-py
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

import time
from gen_py.order_service import OrderProcessor
from gen_py.order_service.ttypes import *
from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol


def main():
    # Make socket
    transport = TSocket.TSocket('127.0.0.1', 9090)

    # Buffering is critical. Raw sockets are very slow
    transport = TTransport.TBufferedTransport(transport)

    # Wrap in a protocol
    protocol = TBinaryProtocol.TBinaryProtocol(transport)

    # Create a client to use the protocol encoder
    client = OrderProcessor.Client(protocol)

    # Connect!
    transport.open()

    # Create a new order
    print("Creating a new order...")
    new_order = Order(
        customer_name="Alice",
        items=["Laptop", "Mouse"],
        total_amount=1200.50
    )
    
    try:
        order_id = client.createOrder(new_order)
        print(f"Order created successfully with ID: {order_id}\n")

        # Retrieve the order
        print("Retrieving the order...")
        retrieved_order = client.getOrder(order_id)
        print(f"Retrieved Order: ID={retrieved_order.id}, Customer={retrieved_order.customer_name}, "
              f"Items={retrieved_order.items}, Total={retrieved_order.total_amount}, "
              f"Status={OrderStatus._VALUES_TO_NAMES[retrieved_order.status]}\n")

        # Update order status
        print("Updating order status to PAID...")
        client.updateOrderStatus(order_id, OrderStatus.PAID)
        print("Order status updated.\n")

        # Retrieve the order again to confirm the status change
        print("Retrieving the order again to confirm status update...")
        updated_order = client.getOrder(order_id)
        print(f"Updated Order Status: {OrderStatus._VALUES_TO_NAMES[updated_order.status]}\n")

    except InvalidOrderException as e:
        print(f"Invalid order: {e.message}")
    except OrderNotFoundException as e:
        print(f"Order not found: {e.message}")
    except Thrift.TException as tx:
        print(f"Thrift exception: {tx.message}")

    # Close!
    transport.close()


if __name__ == '__main__':
    try:
        main()
    except Exception as e:
        print(f"Client error: {e}")