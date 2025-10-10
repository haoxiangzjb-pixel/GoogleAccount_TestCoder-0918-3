# Puppet class for network configuration
class NetworkConfig {
  # Define network interface parameters
  param string $interface_name
  param string $ip_address
  param string $netmask
  param string $gateway

  # Resource to manage the network interface configuration file
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('network_config.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['puppet-agent'],
    notify  => Exec['restart_network'],
  }

  # Exec resource to restart the network service after changes
  exec { 'restart_network':
    command     => "/sbin/ifdown ${interface_name} && /sbin/ifup ${interface_name}",
    refreshonly => true,
  }
}