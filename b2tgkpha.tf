# Terraform configuration for a virtual machine

terraform {
  required_version = ">= 1.0"
  required_providers {
    # Example provider configuration - adjust based on your cloud provider
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine (AWS EC2 instance example)
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"               # Free tier eligible instance type
  
  # Optional: Add a name tag
  tags = {
    Name = "terraform-vm"
  }
  
  # Optional: Configure key pair for SSH access
  # key_name = "your-key-pair"
  
  # Optional: Configure security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
}

# Optional: Define a security group for the VM
resource "aws_security_group" "vm_sg" {
  name        = "terraform-vm-sg"
  description = "Security group for Terraform VM"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}