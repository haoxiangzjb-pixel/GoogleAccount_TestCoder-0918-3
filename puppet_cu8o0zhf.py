#!/usr/bin/env python3
"""
Puppet class for network configuration management.
This class provides methods to configure network settings such as IP addresses,
DNS servers, gateways, and network interfaces.
"""

import json
import os
from typing import Dict, List, Optional


class Puppet:
    """
    A class to manage network configuration using Puppet-like declarative approach.
    """

    def __init__(self, config_file: Optional[str] = None):
        """
        Initialize the Puppet network configurator.

        Args:
            config_file: Optional path to a JSON configuration file.
        """
        self.config_file = config_file
        self.network_config: Dict = {
            "interfaces": {},
            "dns_servers": [],
            "gateway": None,
            "routes": []
        }
        
        if config_file and os.path.exists(config_file):
            self.load_config(config_file)

    def configure_interface(self, name: str, ip_address: str, 
                           netmask: str = "255.255.255.0", 
                           enabled: bool = True) -> 'Puppet':
        """
        Configure a network interface.

        Args:
            name: Interface name (e.g., 'eth0', 'ens192').
            ip_address: IPv4 address for the interface.
            netmask: Subnet mask (default: 255.255.255.0).
            enabled: Whether the interface should be enabled.

        Returns:
            Self for method chaining.
        """
        self.network_config["interfaces"][name] = {
            "ip_address": ip_address,
            "netmask": netmask,
            "enabled": enabled
        }
        return self

    def set_dns_servers(self, servers: List[str]) -> 'Puppet':
        """
        Set DNS server addresses.

        Args:
            servers: List of DNS server IP addresses.

        Returns:
            Self for method chaining.
        """
        self.network_config["dns_servers"] = servers
        return self

    def set_gateway(self, gateway: str) -> 'Puppet':
        """
        Set the default gateway.

        Args:
            gateway: Gateway IP address.

        Returns:
            Self for method chaining.
        """
        self.network_config["gateway"] = gateway
        return self

    def add_route(self, destination: str, gateway: str, 
                  interface: Optional[str] = None) -> 'Puppet':
        """
        Add a static route.

        Args:
            destination: Destination network (CIDR notation).
            gateway: Gateway for the route.
            interface: Optional interface name for the route.

        Returns:
            Self for method chaining.
        """
        route = {
            "destination": destination,
            "gateway": gateway
        }
        if interface:
            route["interface"] = interface
        
        self.network_config["routes"].append(route)
        return self

    def save_config(self, filepath: Optional[str] = None) -> None:
        """
        Save the current network configuration to a JSON file.

        Args:
            filepath: Path to save the configuration. If None, uses the config_file
                     specified during initialization.
        """
        output_path = filepath or self.config_file
        if not output_path:
            raise ValueError("No configuration file path specified.")
        
        with open(output_path, 'w') as f:
            json.dump(self.network_config, f, indent=2)
        print(f"Configuration saved to {output_path}")

    def load_config(self, filepath: str) -> None:
        """
        Load network configuration from a JSON file.

        Args:
            filepath: Path to the configuration file.
        """
        with open(filepath, 'r') as f:
            self.network_config = json.load(f)
        print(f"Configuration loaded from {filepath}")

    def apply(self) -> None:
        """
        Apply the network configuration.
        In a real implementation, this would execute system commands
        to configure the network interfaces.
        """
        print("Applying network configuration...")
        
        for iface_name, iface_config in self.network_config["interfaces"].items():
            status = "enabled" if iface_config["enabled"] else "disabled"
            print(f"  Configuring interface {iface_name}:")
            print(f"    IP: {iface_config['ip_address']}/{iface_config['netmask']}")
            print(f"    Status: {status}")
        
        if self.network_config["dns_servers"]:
            print(f"  Setting DNS servers: {', '.join(self.network_config['dns_servers'])}")
        
        if self.network_config["gateway"]:
            print(f"  Setting default gateway: {self.network_config['gateway']}")
        
        for route in self.network_config["routes"]:
            route_info = f"{route['destination']} via {route['gateway']}"
            if "interface" in route:
                route_info += f" on {route['interface']}"
            print(f"  Adding route: {route_info}")
        
        print("Network configuration applied successfully!")

    def get_config(self) -> Dict:
        """
        Get the current network configuration.

        Returns:
            Dictionary containing the network configuration.
        """
        return self.network_config.copy()

    def __str__(self) -> str:
        """Return a string representation of the configuration."""
        return json.dumps(self.network_config, indent=2)


# Example usage
if __name__ == "__main__":
    # Create a new Puppet instance
    puppet = Puppet()
    
    # Configure network settings
    puppet.configure_interface("eth0", "192.168.1.100", "255.255.255.0")\
          .configure_interface("eth1", "10.0.0.50", "255.255.0.0")\
          .set_dns_servers(["8.8.8.8", "8.8.4.4"])\
          .set_gateway("192.168.1.1")\
          .add_route("172.16.0.0/16", "192.168.1.254", "eth0")
    
    # Display configuration
    print("Current Network Configuration:")
    print(puppet)
    
    # Apply configuration (simulated)
    puppet.apply()
