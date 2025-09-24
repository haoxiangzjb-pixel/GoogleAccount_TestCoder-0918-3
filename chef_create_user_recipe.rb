# Chef Recipe: Create User Account

# This recipe creates a new user account on the system.

user 'generated_user' do
  comment 'User account created by Chef recipe.'
  uid nil # Use the next available UID
  gid 'users' # Assign to the 'users' group
  home '/home/generated_user' # Set the home directory
  shell '/bin/bash' # Set the default shell
  # Note: Setting a real password requires more complex handling (e.g., encrypted_password)
  # For demonstration, the password is set to 'nil', meaning the account is locked.
  password nil
  action :create # The action is to create the user
end