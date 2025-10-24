# Puppet manifest to install Apache
class { 'apache':
  ensure => present,
  enable => true,
  start  => true,
}

# Optional: Add a basic virtual host
apache::vhost { 'default':
  port    => '80',
  docroot => '/var/www/html',
}