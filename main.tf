terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.21.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  profile = "default"
}

resource "aws_instance" "webserver" {
  ami           = "ami-03c870feb7c37e4ff"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-server"
  }
}
output "public_ip" {
    value = aws_instance.webserver.public_ip
}
output "private_ip" {
 value = aws_instance.webserver.private_ip 
}