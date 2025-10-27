# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $title,
  $ipaddress = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = false
} {
  
  # Configure network interface
  if $ipaddress and $netmask {
    # Static IP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      require => Package['network-manager'],
      notify  => Exec['restart-networking'],
    }
  } elsif $dhcp {
    # DHCP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      require => Package['network-manager'],
      notify  => Exec['restart-networking'],
    }
  }

  # Configure DNS settings
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('puppet_network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
      require => Package['bind9'],
    }
  }

  # Set default gateway if specified
  if $gateway {
    exec { "set-gateway-${interface}":
      command     => "/sbin/ip route add default via ${gateway}",
      onlyif      => "/sbin/ip route | grep -q 'default via ${gateway}'",
      refreshonly => true,
    }
  }

  # Package requirements
  package { 'network-manager':
    ensure => installed,
  }

  # Restart networking service when changes are made
  exec { 'restart-networking':
    command     => '/bin/systemctl restart networking',
    refreshonly => true,
  }
}

# Define resource for managing individual network interfaces
define network_interface(
  $ipaddress = undef,
  $netmask = undef,
  $gateway = undef,
  $dhcp = false,
) {
  include puppet_network_config

  # Implementation of individual interface management
  if $dhcp {
    notice("Configuring ${name} for DHCP")
  } else {
    notice("Configuring ${name} with static IP: ${ipaddress}")
  }
}