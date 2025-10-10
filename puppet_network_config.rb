# Класс Puppet для настройки сети
class NetworkConfig {
  # Параметры по умолчанию для интерфейса
  $interface_name = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4'],
) {
  # Ресурс для управления файлом конфигурации интерфейса (на примере Debian/Ubuntu)
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('network_config/interface.erb'),
  }

  # Управление службой сети
  service { 'networking':
    ensure => running,
    enable => true,
    require => File["/etc/network/interfaces.d/${interface_name}"],
    subscribe => File["/etc/network/interfaces.d/${interface_name}"],
  }
}