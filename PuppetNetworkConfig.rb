# Класс Puppet для настройки сети
class NetworkConfig {
  # Параметры класса
  param $interface = 'eth0',
         $ip_address = '192.168.1.10',
         $netmask = '255.255.255.0',
         $gateway = '192.168.1.1',
         $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Ресурс для управления конфигурацией интерфейса
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config.erb'),
    require => Package['linux-base'],
    notify  => Exec['restart_networking'],
  }

  # Ресурс для перезапуска службы сети
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Ресурс для обновления DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('resolv_conf.epp', { servers => $dns_servers }),
  }
}