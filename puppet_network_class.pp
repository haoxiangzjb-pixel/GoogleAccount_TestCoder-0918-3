# A Puppet class for network configuration
class puppet_network_config (
  String $interface_name = 'eth0',
  String $ip_address = '192.168.1.100',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $hostname = 'localhost',
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Configure IP address and netmask
  exec { "configure_ip_${interface_name}":
    command     => "/sbin/ifconfig ${interface_name} ${ip_address} netmask ${netmask}",
    onlyif      => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >& /dev/null",
    refreshonly => true,
  }

  # Set default gateway
  file { '/etc/default/gateway':
    ensure  => file,
    content => "${gateway}\n",
    require => File['/etc/network/interfaces.d/${interface_name}'],
  }

  # Configure DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', {
      'dns_servers' => $dns_servers
    }),
    require => File['/etc/default/gateway'],
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    require => File['/etc/resolv.conf'],
    notify  => Exec['update_hostname'],
  }

  exec { 'update_hostname':
    command     => "/bin/hostnamectl set-hostname ${hostname}",
    refreshonly => true,
  }

  # Ensure network service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface_name}'],
      File['/etc/resolv.conf'],
      File['/etc/hostname'],
    ],
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }
}

# Define a network interface resource
define puppet_network_config::interface (
  String $ipaddress,
  String $netmask = '255.255.255.0',
  Boolean $enable = true,
) {
  # This defines a network interface with specified parameters
  $_interface_name = $name
  file { "/etc/network/interfaces.d/${_interface_name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}