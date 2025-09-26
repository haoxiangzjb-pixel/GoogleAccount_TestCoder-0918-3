# Модуль для настройки сети с помощью класса Puppet
# Файл: puppet_network_config.rb

class Puppet::Type::Network_Interface < Puppet::Type
  @doc = 'Тип ресурса для управления сетевыми интерфейсами.'

  ensurable

  newparam(:name, namevar: true) do
    desc 'Имя сетевого интерфейса, например eth0.'
  end

  newproperty(:ipaddress) do
    desc 'IP-адрес интерфейса.'
    validate do |value|
      # Простая проверка формата IP-адреса
      unless value =~ Resolv::AddressRegex
        raise ArgumentError, "Неверный формат IP-адреса: #{value}"
      end
    end
  end

  newproperty(:netmask) do
    desc 'Маска подсети интерфейса.'
    validate do |value|
      # Простая проверка формата маски подсети
      unless value =~ Resolv::AddressRegex
        raise ArgumentError, "Неверный формат маски подсети: #{value}"
      end
    end
  end

  newproperty(:gateway) do
    desc 'Шлюз по умолчанию.'
    validate do |value|
      # Простая проверка формата IP-адреса
      unless value =~ Resolv::AddressRegex
        raise ArgumentError, "Неверный формат IP-адреса шлюза: #{value}"
      end
    end
  end

  newproperty(:dns_servers, array_matching: :all) do
    desc 'Список DNS-серверов.'
    validate do |value|
      # Простая проверка формата IP-адреса для каждого сервера
      unless value =~ Resolv::AddressRegex
        raise ArgumentError, "Неверный формат IP-адреса DNS-сервера: #{value}"
      end
    end
  end
end

# Провайдер для типа Network_Interface
Puppet::Type.type(:network_interface).provide(:linux) do
  desc 'Провайдер для настройки сетевых интерфейсов в Linux.'

  commands :ip => 'ip'

  def exists?
    # Проверить, существует ли интерфейс
    # Это упрощённый пример
    system("ip link show #{resource[:name]} >/dev/null 2>&1")
  end

  def create
    # Создать/настроить интерфейс
    # Это упрощённый пример
    ip('link', 'set', 'dev', resource[:name], 'up')
    ip('addr', 'add', "#{resource[:ipaddress]}/#{resource[:netmask]}", 'dev', resource[:name])
  end

  def destroy
    # Удалить настройки интерфейса
    # Это упрощённый пример
    ip('addr', 'del', "#{resource[:ipaddress]}/#{resource[:netmask]}", 'dev', resource[:name])
    ip('link', 'set', 'dev', resource[:name], 'down')
  end

  def ipaddress
    # Получить текущий IP-адрес
    # Это упрощённый пример
    current_config = `ip addr show #{resource[:name]} | grep 'inet ' | awk '{print $2}' | cut -d'/' -f1`
    current_config.strip
  end

  def ipaddress=(value)
    # Установить IP-адрес
    # Это упрощённый пример
    current_ip = ipaddress
    if current_ip != ''
      ip('addr', 'del', "#{current_ip}/#{resource[:netmask]}", 'dev', resource[:name])
    end
    ip('addr', 'add', "#{value}/#{resource[:netmask]}", 'dev', resource[:name])
  end

  # Аналогично можно реализовать геттеры и сеттеры для netmask, gateway и dns_servers
end
