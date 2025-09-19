#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Тестовый скрипт для демонстрации работы класса PuppetNetworkManager
"""

import json
from puppet_network_manager import PuppetNetworkManager


def main():
    # Создаем экземпляр менеджера с указанием файла конфигурации
    network_manager = PuppetNetworkManager("/workspace/test_network_config.json")
    
    # Выводим загруженную конфигурацию
    print("Загруженная конфигурация:")
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))
    
    # Добавим еще один маршрут
    print("\nДобавляем новый маршрут...")
    network_manager.add_route("10.20.0.0/16", "10.0.0.1", "eth1")
    
    # Изменим IP адрес для интерфейса eth0
    print("\nИзменяем IP адрес для eth0...")
    network_manager.set_interface_ip("eth0", "192.168.10.60", "255.255.255.0")
    
    # Добавим еще один DNS сервер
    print("\nДобавляем дополнительный DNS сервер...")
    dns_servers = network_manager.get_config().get("dns_servers", [])
    dns_servers.append("76.76.2.0")
    network_manager.set_dns_servers(dns_servers)
    
    # Применяем изменения (в данном случае просто сохраняем в файл)
    print("\nПрименяем конфигурацию...")
    network_manager.apply_config()
    
    # Выводим обновленную конфигурацию
    print("\nОбновленная конфигурация:")
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()