# Chef recipe to create a user
# File name: Y6zIXcwHc9.rb

# Create a system user
user 'myuser' do
  comment 'My Custom User'
  uid 1001
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$xyz$wB0x8S5yP2yQ7e8a9b0c1d/' # This is a placeholder encrypted password
  action :create
end

# Create the user's home directory
directory '/home/myuser' do
  owner 'myuser'
  group 'users'
  mode '0755'
  action :create
end