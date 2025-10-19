#
# Cookbook:: example
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Install the curl package
package 'curl' do
  action :install
end

# Log a message after installation
log 'Curl package has been installed successfully'