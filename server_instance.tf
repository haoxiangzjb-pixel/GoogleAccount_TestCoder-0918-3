resource "server_instance" "example" {
  name          = "web-server-01"
  instance_type = "t3.medium"
  image_id      = "ami-12345678"
  count         = 1

  network_interface {
    subnet_id = "subnet-12345"
    security_groups = ["sg-12345"]
  }

  tags = {
    Name = "WebServer"
    Environment = "production"
  }
}