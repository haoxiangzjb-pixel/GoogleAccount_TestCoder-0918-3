# Chef recipe to create a user
# File name: user_creation_recipe.rb

# Create a system user named 'myappuser'
user 'myappuser' do
  comment 'Application User'
  uid 1001
  gid 'users'
  home '/home/myappuser'
  shell '/bin/bash'
  password '$1$xyz$wz3vEjaN4vbwuH9PQq6gW/' # This is a placeholder encrypted password
  supports manage_home: true
  action :create
end

# Create the user's home directory if it doesn't exist
directory '/home/myappuser' do
  owner 'myappuser'
  group 'users'
  mode '0755'
  action :create
end

# Add a basic bashrc for the user
template "/home/myappuser/.bashrc" do
  source "bashrc.erb"
  owner "myappuser"
  group "users"
  mode "0644"
  variables(
    :user => "myappuser"
  )
end