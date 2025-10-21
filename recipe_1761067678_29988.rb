# Recipe to install a package
#
# This recipe installs a package using the package resource

# Install the desired package
package 'curl' do
  action :install
end

# Additional example with conditional logic
package 'vim' do
  action :install
  not_if 'which vim'
end

# Example of installing package with specific version
# package 'nginx' do
#   version '1.18.0'
#   action :install
# end