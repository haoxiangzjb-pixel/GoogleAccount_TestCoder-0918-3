class puppet {
  # Network configuration parameters
  $network_interfaces = [
    {
      name => 'eth0',
      ip   => '192.168.1.10',
      netmask => '255.255.255.0',
      gateway => '192.168.1.1'
    }
  ]

  # Configure network interfaces
  define network_interface (
    String $name,
    String $ip,
    String $netmask,
    String $gateway
  ) {
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => "auto ${name}\niface ${name} inet static\naddress ${ip}\nnetmask ${netmask}\ngateway ${gateway}\n",
      require => Package['network-manager'],
      notify  => Exec['restart-network']
    }
  }

  # Install network manager package
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Apply network configuration to each interface
  create_resources(network_interface, $network_interfaces)
  
  # DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver 8.8.8.8\nnameserver 8.8.4.4\n",
    require => Package['network-manager'],
  }
}