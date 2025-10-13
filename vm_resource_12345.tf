# Определение ресурса виртуальной машины
resource "virtual_machine" "main" {
  name           = "my-vm-instance"
  machine_type   = "e2-medium"
  zone           = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"

    access_config {
      # Ephemeral public IP
    }
  }
}