"""
Класс Puppet для настройки сети.
Предоставляет методы для конфигурации сетевых интерфейсов, DNS, шлюзов и маршрутов.
"""

import json
from typing import Dict, List, Optional, Any


class Puppet:
    """
    Класс для управления сетевой конфигурацией.
    Поддерживает настройку интерфейсов, DNS, шлюза и статических маршрутов.
    """

    def __init__(self):
        """Инициализация пустой конфигурации."""
        self._config: Dict[str, Any] = {
            "interfaces": {},
            "dns_servers": [],
            "gateway": None,
            "routes": []
        }

    def configure_interface(
        self,
        name: str,
        ip_address: Optional[str] = None,
        netmask: Optional[str] = None,
        enabled: bool = True
    ) -> "Puppet":
        """
        Настройка сетевого интерфейса.

        :param name: Имя интерфейса (например, 'eth0', 'ens33')
        :param ip_address: IP-адрес интерфейса
        :param netmask: Маска подсети
        :param enabled: Статус интерфейса (включен/выключен)
        :return: Самообъект для цепочки вызовов
        """
        self._config["interfaces"][name] = {
            "ip_address": ip_address,
            "netmask": netmask,
            "enabled": enabled
        }
        return self

    def set_dns_servers(self, servers: List[str]) -> "Puppet":
        """
        Установка DNS-серверов.

        :param servers: Список IP-адресов DNS-серверов
        :return: Самообъект для цепочки вызовов
        """
        self._config["dns_servers"] = servers
        return self

    def set_gateway(self, gateway: str) -> "Puppet":
        """
        Установка шлюза по умолчанию.

        :param gateway: IP-адрес шлюза
        :return: Самообъект для цепочки вызовов
        """
        self._config["gateway"] = gateway
        return self

    def add_route(
        self,
        destination: str,
        gateway: str,
        interface: Optional[str] = None
    ) -> "Puppet":
        """
        Добавление статического маршрута.

        :param destination: Сеть назначения (например, '10.0.0.0/8')
        :param gateway: Шлюз для маршрута
        :param interface: Интерфейс для маршрута (опционально)
        :return: Самообъект для цепочки вызовов
        """
        route = {
            "destination": destination,
            "gateway": gateway
        }
        if interface:
            route["interface"] = interface
        self._config["routes"].append(route)
        return self

    def get_config(self) -> Dict[str, Any]:
        """
        Получение текущей конфигурации.

        :return: Словарь с текущей конфигурацией
        """
        return self._config.copy()

    def save_config(self, filepath: str) -> None:
        """
        Сохранение конфигурации в JSON-файл.

        :param filepath: Путь к файлу для сохранения
        """
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(self._config, f, indent=2, ensure_ascii=False)

    def load_config(self, filepath: str) -> "Puppet":
        """
        Загрузка конфигурации из JSON-файла.

        :param filepath: Путь к файлу для загрузки
        :return: Самообъект для цепочки вызовов
        """
        with open(filepath, 'r', encoding='utf-8') as f:
            self._config = json.load(f)
        return self

    def apply(self, dry_run: bool = True) -> Dict[str, Any]:
        """
        Применение конфигурации.

        :param dry_run: Если True, только симулирует применение без реальных изменений
        :return: Отчёт о применённых изменениях
        """
        report = {
            "dry_run": dry_run,
            "interfaces_configured": list(self._config["interfaces"].keys()),
            "dns_set": self._config["dns_servers"],
            "gateway_set": self._config["gateway"],
            "routes_added": len(self._config["routes"]),
            "status": "simulated" if dry_run else "applied"
        }

        if not dry_run:
            # Здесь должна быть реальная логика применения конфигурации
            # Например, вызов системных команд через subprocess
            report["status"] = "applied"

        return report

    def reset(self) -> "Puppet":
        """
        Сброс конфигурации к значениям по умолчанию.

        :return: Самообъект для цепочки вызовов
        """
        self._config = {
            "interfaces": {},
            "dns_servers": [],
            "gateway": None,
            "routes": []
        }
        return self


if __name__ == "__main__":
    # Пример использования
    puppet = Puppet()

    # Настройка сети с использованием цепочки вызовов
    puppet.configure_interface("eth0", "192.168.1.100", "255.255.255.0", True)\
          .configure_interface("eth1", "10.0.0.50", "255.255.0.0", True)\
          .set_dns_servers(["8.8.8.8", "8.8.4.4"])\
          .set_gateway("192.168.1.1")\
          .add_route("172.16.0.0/12", "192.168.1.254", "eth0")

    # Получение конфигурации
    config = puppet.get_config()
    print("Текущая конфигурация:")
    print(json.dumps(config, indent=2, ensure_ascii=False))

    # Применение конфигурации (симуляция)
    print("\nПрименение конфигурации:")
    report = puppet.apply(dry_run=True)
    print(json.dumps(report, indent=2, ensure_ascii=False))

    # Сохранение конфигурации
    puppet.save_config("network_config.json")
    print("\nКонфигурация сохранена в network_config.json")

    # Загрузка конфигурации в новый экземпляр
    puppet2 = Puppet()
    puppet2.load_config("network_config.json")
    print("\nКонфигурация загружена из файла:")
    print(json.dumps(puppet2.get_config(), indent=2, ensure_ascii=False))
