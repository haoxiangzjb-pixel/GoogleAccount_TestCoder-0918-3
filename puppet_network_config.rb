# Класс Puppet для настройки сетевых интерфейсов
class NetworkConfig {
  # Параметры класса
  param $interface_name = 'eth0',
  param $ip_address = '192.168.1.10',
  param $netmask = '255.255.255.0',
  param $gateway = '192.168.1.1',
  param $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Ресурс для управления сетевым интерфейсом (упрощённый пример для Linux)
  # В реальной реализации потребуется более сложная логика для разных ОС
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-networking'],
  }

  # Установка пакета network-manager, если он отсутствует
  package { 'network-manager':
    ensure => installed,
  }

  # Команда для перезапуска сетевого сервиса
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${interface_name} && /sbin/ifup ${interface_name}',
    refreshonly => true,
  }

  # Ресурс для настройки DNS (редактирование /etc/resolv.conf)
  # Не рекомендуется в реальных сценариях без учёта диспетчера сети
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv.conf.epp', { servers => $dns_servers }),
  }
}