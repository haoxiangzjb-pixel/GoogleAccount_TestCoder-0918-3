# Класс Puppet для настройки сети
class NetworkConfig
  # Конструктор класса
  def initialize(interface_name, ip_address, netmask, gateway)
    @interface_name = interface_name
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Метод для генерации Puppet манифеста
  def generate_manifest
    manifest = <<~MANIFEST
      # Манифест для настройки сети с помощью Puppet
      # Интерфейс: #{@interface_name}

      file { '/etc/network/interfaces.d/config_#{@interface_name}':
        ensure  => file,
        content => "
      auto #{@interface_name}
      iface #{@interface_name} inet static
          address #{@ip_address}
          netmask #{@netmask}
          gateway #{@gateway}
        ",
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
      }

      # Перезапуск службы сети для применения изменений
      exec { "restart_network_#{@interface_name}":
        command     => "/sbin/ifdown #{@interface_name} && /sbin/ifup #{@interface_name}",
        refreshonly => true,
        subscribe   => File['/etc/network/interfaces.d/config_#{@interface_name}'],
      }
    MANIFEST
    return manifest
  end

  # Метод для вывода информации о конфигурации
  def print_config
    puts "Конфигурация интерфейса #{@interface_name}:"
    puts "  IP-адрес: #{@ip_address}"
    puts "  Маска подсети: #{@netmask}"
    puts "  Шлюз: #{@gateway}"
  end
end

# Пример использования класса
# config = NetworkConfig.new('eth0', '192.168.1.10', '255.255.255.0', '192.168.1.1')
# config.print_config
# puts config.generate_manifest