# A Puppet class for network configuration
class Puppet {
  # Method to configure network interface
  def self.configure_interface(interface_name, ip_address, netmask, gateway)
    # In a real implementation, this would interact with Puppet's resource types
    puts "Configuring network interface: #{interface_name}"
    puts "IP Address: #{ip_address}"
    puts "Netmask: #{netmask}"
    puts "Gateway: #{gateway}"
    
    # Example of how Puppet resources might be defined
    # This is a simplified representation
    network_config = {
      :interface => interface_name,
      :ipaddress => ip_address,
      :netmask => netmask,
      :gateway => gateway
    }
    
    return network_config
  end
  
  # Method to configure DNS settings
  def self.configure_dns(dns_servers)
    puts "Configuring DNS servers: #{dns_servers.join(', ')}"
    return { :dns_servers => dns_servers }
  end
  
  # Method to configure hostname
  def self.configure_hostname(hostname)
    puts "Configuring hostname: #{hostname}"
    return { :hostname => hostname }
  end
  
  # Method to apply all network configurations
  def self.apply_network_config(interface_name, ip_address, netmask, gateway, dns_servers, hostname)
    interface_config = configure_interface(interface_name, ip_address, netmask, gateway)
    dns_config = configure_dns(dns_servers)
    hostname_config = configure_hostname(hostname)
    
    puts "Network configuration applied successfully!"
    
    return {
      :interface => interface_config,
      :dns => dns_config,
      :hostname => hostname_config
    }
  end
}

# Example usage:
# Puppet.apply_network_config('eth0', '192.168.1.100', '255.255.255.0', '192.168.1.1', ['8.8.8.8', '8.8.4.4'], 'myserver.local')