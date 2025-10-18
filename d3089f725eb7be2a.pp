class Puppet {
  # Network configuration class for Puppet
  
  # Define a parameterized class to configure network interfaces
  class network_config (
    String $interface_name = 'eth0',
    String $ip_address = '192.168.1.10',
    String $netmask = '255.255.255.0',
    String $gateway = '192.168.1.1',
    Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  ) {
    
    # Configure network interface
    file { "/etc/network/interfaces.d/${interface_name}":
      ensure  => file,
      content => template('network/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
    
    # Set up DNS configuration
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network/resolv_conf.epp',
        { 
          'dns_servers' => $dns_servers 
        }
      ),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Install required packages
    package { 'network-manager':
      ensure => installed,
    }
    
    # Ensure networking service is running
    service { 'networking':
      ensure  => running,
      enable  => true,
      require => [Package['network-manager'], File["/etc/network/interfaces.d/${interface_name}"]],
    }
    
    # Configure hostname
    file { '/etc/hostname':
      ensure  => file,
      content => "${interface_name}-configured\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
  
  # Alternative method using network provider
  define network_interface(
    String $ipaddr,
    String $netmask = '255.255.255.0',
    Boolean $onboot = true,
    String $bootproto = 'static',
    String $type = 'Ethernet',
  ) {
    # Create network interface configuration
    file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
      ensure  => file,
      content => "
TYPE=${type}
BOOTPROTO=${bootproto}
NAME=${name}
DEVICE=${name}
ONBOOT=${onboot ? { true => 'yes', false => 'no' }}
IPADDR=${ipaddr}
NETMASK=${netmask}
",
      mode    => '0644',
      owner   => 'root',
      group   => 'root',
    }
  }
}