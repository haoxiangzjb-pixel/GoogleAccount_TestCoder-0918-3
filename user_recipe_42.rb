#
# Cookbook:: user_management
# Recipe:: create_user
#
# Copyright:: 2025, Your Name
#

# Creates a user named 'newuser'
user 'newuser' do
  comment 'A new user account'
  uid 1234
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$1$some_hash' # This should be a real hash in production
  action :create
end

# Ensures the user's home directory is created
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  not_if { ::File.exist?('/home/newuser') } # Prevents error if user recipe is run multiple times
end
