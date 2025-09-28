# Класс PuppetNetworkConfigurator для настройки сети с использованием Puppet
class PuppetNetworkConfigurator
  # Инициализирует объект с базовой информацией о хосте
  def initialize(hostname, ip_address, netmask, gateway)
    @hostname = hostname
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Генерирует ресурс Puppet для управления именем хоста
  def puppet_hostname_resource
    "host { '#{@hostname}':
      ip => '#{@ip_address}',
    }"
  end

  # Генерирует ресурс Puppet для настройки сетевого интерфейса (упрощённо)
  def puppet_network_interface_resource(interface = 'eth0')
    "# Настройка интерфейса #{interface} (пример для Linux)
# Рекомендуется использовать модули типа 'puppetlabs-network' в продакшене
exec { \"configure_#{interface}\": 
  command => \"/sbin/ifconfig #{interface} #{@ip_address} netmask #{@netmask}\",
  path    => ['/bin', '/sbin', '/usr/bin', '/usr/sbin'],
  onlyif  => \"/bin/expr '#{@ip_address}' : '[0-9][0-9]*\\.[0-9][0-9]*\\.[0-9][0-9]*\\.[0-9][0-9]*$' > /dev/null\",
}
"
  end

  # Генерирует ресурс Puppet для настройки шлюза по умолчанию (упрощённо)
  def puppet_default_route_resource
    "exec { 'set_default_route':
  command => \"/sbin/ip route add default via #{@gateway}\",
  path    => ['/bin', '/sbin', '/usr/bin', '/usr/sbin'],
  onlyif  => \"/bin/expr '#{@gateway}' : '[0-9][0-9]*\\.[0-9][0-9]*\\.[0-9][0-9]*\\.[0-9][0-9]*$' > /dev/null\",
}
"
  end

  # Выводит все сгенерированные ресурсы Puppet
  def generate_puppet_manifest
    manifest = "# Сгенерированный манифест Puppet для #{@hostname}\n\n"
    manifest += puppet_hostname_resource + "\n\n"
    manifest += puppet_network_interface_resource + "\n"
    manifest += puppet_default_route_resource
    manifest
  end
end

# Пример использования:
# config = PuppetNetworkConfigurator.new('myhost.local', '192.168.1.10', '255.255.255.0', '192.168.1.1')
# puts config.generate_puppet_manifest