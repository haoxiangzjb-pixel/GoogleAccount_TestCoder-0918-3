# Chef Recipe to Install a Package
#
# This recipe installs a package using Chef's package resource.

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing different packages based on platform
case node['platform_family']
when 'debian'
  package 'wget' do
    action :install
  end
when 'rhel', 'fedora'
  package 'wget' do
    action :install
  end
end

# You can also install a specific package version
# package 'nginx' do
#   version '1.14.0'
#   action :install
# end

puts "Package installation recipe executed successfully!"