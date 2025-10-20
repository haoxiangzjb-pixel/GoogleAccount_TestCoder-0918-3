# Chef Recipe to Create a User

# Create a user with specified attributes
user 'newuser' do
  comment 'A new user account'
  uid 1234
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$1$somehashedpassword'  # This should be a properly hashed password
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'newuser'
  append true
end