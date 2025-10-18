# Chef recipe to create a user

user 'example_user' do
  comment 'Example User'
  uid 1001
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$6$salt$encrypted_password_here'  # This should be a properly encrypted password
  action [:create, :manage]
end