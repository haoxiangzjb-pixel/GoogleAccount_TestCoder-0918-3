#!/bin/bash

cd /workspace/thrift_orders

echo "Starting Thrift Order Service server in background..."
python3 order_server.py > server.log 2>&1 &

# Ждем немного, чтобы сервер успел запуститься
sleep 3

echo "Running client test..."
python3 order_client.py

echo "Stopping server..."
pkill -f order_server.py

echo "Done! Check server.log for server output."