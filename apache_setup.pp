# Puppet manifest to install and manage Apache
class apache {
  # Ensure the Apache package is installed
  package { 'httpd':
    ensure => installed,
  }

  # Ensure the Apache service is running and enabled on boot
  service { 'httpd':
    ensure  => running,
    enable  => true,
    require => Package['httpd'], # Apache package must be installed first
  }

  # Create a basic index.html file
  file { '/var/www/html/index.html':
    ensure  => file,
    content => "<html><body><h1>Hello from Puppet!</h1></body></html>",
    require => Service['httpd'], # Apache service must be running first
  }
}

# Apply the class
include apache