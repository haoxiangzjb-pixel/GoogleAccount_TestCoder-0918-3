resource "random_id" "vm_id" {
  byte_length = 4
}

resource "tls_private_key" "vm_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key_pem" {
  content  = tls_private_key.vm_key.private_key_pem
  filename = "vm_key_${random_id.vm_id.hex}.pem"
}

resource "local_file" "public_key_openssh" {
  content  = tls_private_key.vm_key.public_key_openssh
  filename = "vm_key_${random_id.vm_id.hex}.pub"
}

# Заглушка для ресурса виртуальной машины
# resource "some_provider_instance" "vm" {
#   name = "vm-${random_id.vm_id.hex}"
#   key  = local_file.private_key_pem.filename
# }