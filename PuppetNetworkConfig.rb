# A sample Puppet class for network configuration
class PuppetNetworkConfig {
  # Constructor to initialize network parameters
  def initialize(interface, ip_address, netmask, gateway)
    @interface = interface
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Method to generate a sample configuration string
  def generate_config()
    config = "Interface: #{@interface}\nIP Address: #{@ip_address}\nNetmask: #{@netmask}\nGateway: #{@gateway}\n"
    return config
  end
}

# Example usage:
# my_network = PuppetNetworkConfig.new("eth0", "192.168.1.10", "255.255.255.0", "192.168.1.1")
# puts my_network.generate_config()