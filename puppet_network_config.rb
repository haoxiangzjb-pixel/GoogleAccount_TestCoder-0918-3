# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  $network_interface = $title
  $ip_address = undef
  $netmask = '255.255.255.0'
  $gateway = undef
  $dns_servers = []
  $dhcp = false

  # Main network configuration resource
  exec { "configure_network_${network_interface}":
    command => generate_network_config($network_interface, $ip_address, $netmask, $gateway, $dns_servers, $dhcp),
    onlyif  => "/bin/test ! -f /etc/network/configured_${network_interface}",
    require => Package['network-manager'],
  }

  # Function to generate network configuration
  define generate_network_config(
    String $interface,
    Optional[String] $ip_addr,
    String $netmask = '255.255.255.0',
    Optional[String] $gateway = undef,
    Array[String] $dns = [],
    Boolean $use_dhcp = false
  ) {
    # Create network interface configuration file
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet/network_interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }

    # Configure DNS if specified
    if $dns != [] {
      file { '/etc/resolv.conf':
        ensure  => file,
        content => generate_dns_config($dns),
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
      }
    }

    # Restart network service after configuration
    exec { "restart_network_${interface}":
      command     => '/sbin/service networking restart',
      refreshonly => true,
      subscribe   => [File["/etc/network/interfaces.d/${interface}"], File['/etc/resolv.conf']],
    }
  }

  # Function to generate DNS configuration
  define generate_dns_config(Array[String] $dns_servers) {
    $content = $dns_servers.map |$server| { "nameserver ${server}" }.join("\n")
    $content += "\n"
  }

  # Package installation for network tools
  package { 'network-manager':
    ensure => installed,
  }

  # Firewall configuration (optional)
  firewall { "allow_network_${network_interface}":
    dport  => 53,
    proto  => tcp,
    action => accept,
    before => Exec["configure_network_${network_interface}"],
  }
}