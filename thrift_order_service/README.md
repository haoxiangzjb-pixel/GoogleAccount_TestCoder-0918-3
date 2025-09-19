# Thrift Order Service

Этот проект демонстрирует реализацию сервиса обработки заказов с использованием Apache Thrift.

## Структура проекта

- `order_service.thrift` - файл определения интерфейса Thrift
- `gen-py/` - сгенерированный Python код
- `gen-java/` - сгенерированный Java код
- `server.py` - реализация сервера на Python
- `client.py` - клиент для тестирования на Python

## Определение сервиса

Сервис предоставляет следующие операции:
- `createOrder` - создание нового заказа
- `getOrder` - получение информации о заказе по ID
- `updateOrderStatus` - обновление статуса заказа
- `deleteOrder` - удаление заказа

## Запуск сервиса

1. Запустите сервер:
   ```
   python server.py
   ```

2. В отдельном терминале запустите клиент:
   ```
   python client.py
   ```

## Требования

- Python 3.x
- Apache Thrift compiler
- Python thrift библиотека

## Установка зависимостей

```bash
# Установка Thrift compiler (Debian/Ubuntu)
apt-get install thrift-compiler

# Установка Python библиотеки
pip install thrift

# Генерация кода (уже выполнена)
thrift --gen py order_service.thrift
thrift --gen java order_service.thrift
```