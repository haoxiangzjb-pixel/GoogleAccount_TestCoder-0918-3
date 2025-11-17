# Terraform configuration for a virtual machine
terraform {
  required_version = ">= 0.12"
}

# Example virtual machine resource (using null_resource as a placeholder)
# In a real scenario, this would be a specific provider resource like aws_instance, azurerm_virtual_machine, etc.
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource
  # In a real implementation, you would use the appropriate provider-specific resource
  # For example, for AWS: aws_instance, for Azure: azurerm_virtual_machine, etc.
  
  triggers = {
    # This ensures the resource is recreated if any of these values change
    vm_name = "example-vm"
    vm_size = "standard"
  }
  
  # Provisioning scripts would go here
  provisioner "local-exec" {
    command = "echo 'Provisioning virtual machine...'"
  }
}

# Variables that might be used for the VM configuration
variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "example-vm"
}

variable "vm_size" {
  description = "Size/type of the virtual machine"
  type        = string
  default     = "standard"
}

# Output values
output "vm_id" {
  description = "ID of the created virtual machine"
  value       = null_resource.virtual_machine.id
}

output "vm_name" {
  description = "Name of the created virtual machine"
  value       = var.vm_name
}
