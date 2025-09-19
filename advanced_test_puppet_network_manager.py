#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Расширенный пример использования класса PuppetNetworkManager
с возможностью отката изменений
"""

import json
import shutil
from puppet_network_manager import PuppetNetworkManager


class AdvancedPuppetNetworkManager(PuppetNetworkManager):
    """
    Расширенная версия PuppetNetworkManager с возможностью отката изменений
    """
    
    def __init__(self, config_file: str = "network_config.json"):
        super().__init__(config_file)
        self.backup_file = f"{config_file}.backup"
    
    def create_backup(self) -> bool:
        """Создание резервной копии конфигурации"""
        try:
            shutil.copy2(self.config_file, self.backup_file)
            self.logger.info(f"Резервная копия создана: {self.backup_file}")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка создания резервной копии: {e}")
            return False
    
    def restore_backup(self) -> bool:
        """Восстановление конфигурации из резервной копии"""
        try:
            shutil.copy2(self.backup_file, self.config_file)
            self.config = self._load_config()
            self.logger.info(f"Конфигурация восстановлена из: {self.backup_file}")
            return True
        except Exception as e:
            self.logger.error(f"Ошибка восстановления из резервной копии: {e}")
            return False


def main():
    # Создаем экземпляр расширенного менеджера
    network_manager = AdvancedPuppetNetworkManager("/workspace/test_network_config.json")
    
    # Создаем резервную копию перед изменениями
    print("Создаем резервную копию конфигурации...")
    network_manager.create_backup()
    
    # Выводим исходную конфигурацию
    print("\nИсходная конфигурация:")
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))
    
    # Внесем несколько изменений
    print("\nВнесение изменений...")
    
    # Изменяем IP адрес для интерфейса eth1
    network_manager.set_interface_ip("eth1", "10.0.1.100", "255.255.0.0")
    
    # Добавляем новый маршрут
    network_manager.add_route("192.168.30.0/24", "192.168.10.254")
    
    # Очищаем список DNS серверов и задаем новый
    network_manager.set_dns_servers(["8.8.4.4"])
    
    # Применяем изменения
    print("\nПрименяем изменения...")
    network_manager.apply_config()
    
    # Выводим обновленную конфигурацию
    print("\nОбновленная конфигурация:")
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))
    
    # Теперь восстановим конфигурацию из резервной копии
    print("\nВосстанавливаем конфигурацию из резервной копии...")
    network_manager.restore_backup()
    network_manager.apply_config()
    
    # Выводим восстановленную конфигурацию
    print("\nВосстановленная конфигурация:")
    print(json.dumps(network_manager.get_config(), indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()