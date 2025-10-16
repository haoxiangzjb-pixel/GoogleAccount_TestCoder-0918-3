# Puppet manifest to install Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure    => running,
    enable    => true,
    require   => Package['apache2'],
  }

  # Basic firewall rule to allow HTTP traffic (adjust as needed for your system)
  # This is commented out as firewall implementations vary
  # firewall { '100 allow http':
  #   port   => '80',
  #   proto  => 'tcp',
  #   action => 'accept',
  # }
}

# Apply the class
include apache_install