# Chef recipe to install a package

# Install the 'curl' package
package 'curl' do
  action :install
end

# Example of installing a different package - uncomment to use
# package 'git' do
#   action :install
# end