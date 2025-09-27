# Terraform configuration for a basic virtual machine

terraform {
  required_providers {
    # This example uses the 'null' provider to simulate a VM.
    # In a real scenario, you would use a specific cloud provider like 'aws', 'azurerm', or 'google'.
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

# Data source to get information about the current machine (simulated)
data "null_data_source" "vm_info" {
  inputs = {
    name = "my-vm"
    cpu  = 2
    ram  = "4GB"
  }
}

# Resource representing a virtual machine
resource "null_resource" "virtual_machine" {
  # Triggers can be used to force recreation if certain conditions change
  triggers = {
    configuration = "${data.null_data_source.vm_info.outputs.name}-${data.null_data_source.vm_info.outputs.cpu}"
  }

  # Provisioner block can be used to run scripts after creation
  # For this example, we'll just use a local-exec provisioner to print a message
  provisioner "local-exec" {
    command = "echo 'Virtual machine ${data.null_data_source.vm_info.outputs.name} has been provisioned with ${data.null_data_source.vm_info.outputs.cpu} CPU(s) and ${data.null_data_source.vm_info.outputs.ram} RAM.'"
  }
}

output "vm_name" {
  value = null_resource.virtual_machine.id
}