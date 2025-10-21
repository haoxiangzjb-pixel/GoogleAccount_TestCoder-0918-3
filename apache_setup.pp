# Puppet manifest to install Apache
class { 'apache':
  ensure => installed,
  enable => true,
  start  => true,
}

# Optional: Create a basic virtual host
apache::vhost { 'default':
  port    => '80',
  docroot => '/var/www/html',
}