# frozen_string_literal: true

require 'puppet'

Puppet::Type.newtype(:network_config) do
  @doc = 'Manages basic network interface configuration.'

  ensurable

  newparam(:name, namevar: true) do
    desc 'The name of the network interface (e.g., eth0).'
  end

  newproperty(:ipaddress) do
    desc 'The IP address for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid IP address format: #{value}"
      end
    end
  end

  newproperty(:netmask) do
    desc 'The netmask for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid netmask format: #{value}"
      end
    end
  end

  newproperty(:gateway) do
    desc 'The default gateway for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid gateway format: #{value}"
      end
    end
  end

  newproperty(:dns_servers, array_matching: :all) do
    desc 'An array of DNS server addresses.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid DNS server address format: #{value}"
      end
    end

    def is_to_s(value)
      value.inspect
    end

    def should_to_s(value)
      value.inspect
    end
  end
end
