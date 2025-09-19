#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Puppet класс для настройки сети
"""

import json
import subprocess
import logging
from typing import Dict, List, Optional


class PuppetNetworkManager:
    """
    Класс для управления сетевой конфигурацией через Puppet
    """
    
    def __init__(self, config_file: str = "network_config.json"):
        """
        Инициализация менеджера сети
        
        Args:
            config_file (str): Путь к файлу конфигурации
        """
        self.config_file = config_file
        self.config = self._load_config()
        self.logger = self._setup_logger()
    
    def _setup_logger(self) -> logging.Logger:
        """Настройка логгера"""
        logger = logging.getLogger("PuppetNetworkManager")
        logger.setLevel(logging.INFO)
        
        handler = logging.StreamHandler()
        formatter = logging.Formatter(
            '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
        )
        handler.setFormatter(formatter)
        logger.addHandler(handler)
        
        return logger
    
    def _load_config(self) -> Dict:
        """
        Загрузка конфигурации из файла
        
        Returns:
            Dict: Словарь с конфигурацией сети
        """
        try:
            with open(self.config_file, 'r') as f:
                return json.load(f)
        except FileNotFoundError:
            self.logger.warning(f"Файл конфигурации {self.config_file} не найден. Создаю пустой конфиг.")
            return {}
        except json.JSONDecodeError:
            self.logger.error(f"Ошибка чтения файла конфигурации {self.config_file}")
            return {}
    
    def save_config(self) -> None:
        """Сохранение конфигурации в файл"""
        try:
            with open(self.config_file, 'w') as f:
                json.dump(self.config, f, indent=4)
            self.logger.info(f"Конфигурация сохранена в {self.config_file}")
        except Exception as e:
            self.logger.error(f"Ошибка сохранения конфигурации: {e}")
    
    def set_interface_ip(self, interface: str, ip_address: str, netmask: str) -> bool:
        """
        Установка IP адреса для интерфейса
        
        Args:
            interface (str): Имя сетевого интерфейса
            ip_address (str): IP адрес
            netmask (str): Маска подсети
            
        Returns:
            bool: Результат выполнения операции
        """
        try:
            # Сохраняем конфигурацию в объекте
            if 'interfaces' not in self.config:
                self.config['interfaces'] = {}
                
            self.config['interfaces'][interface] = {
                'ip_address': ip_address,
                'netmask': netmask
            }
            
            # Здесь могла бы быть реализация применения настроек через системные вызовы
            self.logger.info(f"Установлен IP {ip_address}/{netmask} для интерфейса {interface}")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка установки IP адреса: {e}")
            return False
    
    def add_route(self, destination: str, gateway: str, interface: Optional[str] = None) -> bool:
        """
        Добавление статического маршрута
        
        Args:
            destination (str): Адрес назначения (может быть сетью)
            gateway (str): Шлюз
            interface (str, optional): Интерфейс
            
        Returns:
            bool: Результат выполнения операции
        """
        try:
            if 'routes' not in self.config:
                self.config['routes'] = []
            
            route = {
                'destination': destination,
                'gateway': gateway
            }
            
            if interface:
                route['interface'] = interface
                
            self.config['routes'].append(route)
            self.logger.info(f"Добавлен маршрут к {destination} через {gateway}")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка добавления маршрута: {e}")
            return False
    
    def set_dns_servers(self, dns_servers: List[str]) -> bool:
        """
        Установка DNS серверов
        
        Args:
            dns_servers (List[str]): Список DNS серверов
            
        Returns:
            bool: Результат выполнения операции
        """
        try:
            self.config['dns_servers'] = dns_servers
            self.logger.info(f"Установлены DNS серверы: {', '.join(dns_servers)}")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка установки DNS серверов: {e}")
            return False
    
    def apply_config(self) -> bool:
        """
        Применение всей конфигурации сети
        В реальной реализации здесь будут системные вызовы
        
        Returns:
            bool: Результат применения конфигурации
        """
        try:
            # Сохраняем конфигурацию в файл
            self.save_config()
            
            # В реальной реализации здесь будут вызовы системных команд
            # например, для Linux это могут быть команды ip, route, nmcli и т.д.
            
            self.logger.info("Конфигурация сети применена успешно")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка применения конфигурации: {e}")
            return False
    
    def get_config(self) -> Dict:
        """
        Получение текущей конфигурации
        
        Returns:
            Dict: Текущая конфигурация
        """
        return self.config


# Пример использования
if __name__ == "__main__":
    # Создаем экземпляр менеджера
    network_manager = PuppetNetworkManager("example_network_config.json")
    
    # Настраиваем интерфейс
    network_manager.set_interface_ip("eth0", "192.168.1.100", "255.255.255.0")
    
    # Добавляем маршруты
    network_manager.add_route("10.0.0.0/8", "192.168.1.1")
    network_manager.add_route("172.16.0.0/12", "192.168.1.1", "eth0")
    
    # Настраиваем DNS
    network_manager.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    
    # Применяем конфигурацию
    network_manager.apply_config()
    
    # Выводим текущую конфигурацию
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))