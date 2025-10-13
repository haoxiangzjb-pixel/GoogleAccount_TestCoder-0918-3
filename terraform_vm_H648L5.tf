# Определение ресурса виртуальной машины (демонстрационный пример с использованием провайдера random)
resource "random_id" "vm_instance_id" {
  byte_length = 8
}

output "vm_instance_id" {
  value = random_id.vm_instance_id.hex
}