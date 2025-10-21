#!/usr/bin/env python3
import sys
import time
from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol

# Import the generated modules
sys.path.append('gen-py')
from order_service import OrderService
from order_service.ttypes import *

def test_order_service():
    try:
        # Create socket and transport
        transport = TSocket.TSocket('localhost', 9090)
        transport = TTransport.TBufferedTransport(transport)
        protocol = TBinaryProtocol.TBinaryProtocol(transport)
        
        # Create client
        client = OrderService.Client(protocol)
        
        # Open transport
        transport.open()
        
        print("Connected to order service")
        
        # Create a test item
        item1 = Item(id=1, name="Laptop", quantity=1, price=999.99)
        item2 = Item(id=2, name="Mouse", quantity=2, price=25.50)
        
        # Create an order
        order = Order(
            customer_id="customer123",
            items=[item1, item2],
            total_amount=1050.99,
            status=OrderStatus.PENDING
        )
        
        print("Creating order...")
        order_id = client.createOrder(order)
        print(f"Created order with ID: {order_id}")
        
        # Get the order
        print(f"\nGetting order with ID: {order_id}")
        retrieved_order = client.getOrder(order_id)
        print(f"Order ID: {retrieved_order.id}")
        print(f"Customer ID: {retrieved_order.customer_id}")
        print(f"Status: {retrieved_order.status}")
        print(f"Total Amount: ${retrieved_order.total_amount}")
        print(f"Items: {len(retrieved_order.items)}")
        
        # Update order status
        print(f"\nUpdating order status to CONFIRMED...")
        success = client.updateOrderStatus(order_id, OrderStatus.CONFIRMED)
        print(f"Update status: {success}")
        
        # Get updated order
        updated_order = client.getOrder(order_id)
        print(f"Updated status: {updated_order.status}")
        
        # Get orders by customer
        print(f"\nGetting all orders for customer 'customer123'...")
        customer_orders = client.getOrdersByCustomer("customer123")
        print(f"Found {len(customer_orders)} orders for this customer")
        
        # Get orders by status
        print(f"\nGetting all PENDING orders...")
        pending_orders = client.getOrdersByStatus(OrderStatus.PENDING)
        print(f"Found {len(pending_orders)} pending orders")
        
        # Close transport
        transport.close()
        print("\nDisconnected from order service")
        
    except Thrift.TException as tx:
        print(f'Thrift exception: {tx.message}')
    except Exception as e:
        print(f'Error: {str(e)}')

if __name__ == '__main__':
    test_order_service()