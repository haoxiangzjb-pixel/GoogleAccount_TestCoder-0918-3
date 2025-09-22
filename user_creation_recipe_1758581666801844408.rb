# Chef recipe to create a user
# File name: create_user.rb

# Create a system user
user 'my_app_user' do
  comment 'Application User'
  uid 1001
  gid 1001
  home '/home/my_app_user'
  shell '/bin/bash'
  password '$1$xyz$wHSRH3PkF2JUwsEgLJLw8/'
  action :create
end

# Create the user's home directory
directory '/home/my_app_user' do
  owner 'my_app_user'
  group 'my_app_user'
  mode '0755'
  action :create
end