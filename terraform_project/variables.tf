variable "instance_type" {
  description = "Тип EC2 инстанса"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "ID AMI для EC2 инстанса"
  type        = string
  default     = "ami-0c55b159cbfafe1d0" # Ubuntu 20.04 LTS
}

variable "key_name" {
  description = "Имя ключевой пары для SSH доступа"
  type        = string
  default     = "my-key-pair"
}

variable "region" {
  description = "Регион AWS"
  type        = string
  default     = "us-west-2"
}