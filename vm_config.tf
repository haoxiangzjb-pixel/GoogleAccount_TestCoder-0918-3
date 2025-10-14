# Random file name: vm_config.tf

# This is a basic Terraform configuration for a virtual machine.
# Note: This is a template and might require provider-specific details.

resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI ID (example, check for latest)
  instance_type = "t3.micro"

  tags = {
    Name = "WebServerInstance"
  }
}