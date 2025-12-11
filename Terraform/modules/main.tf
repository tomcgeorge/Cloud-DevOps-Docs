provider "aws" {
  # Replace with your IAM user/role credentials or prefer environment/STS
  access_key = "YOUR_AWS_ACCESS_KEY_ID_HERE"
  secret_key = "YOUR_AWS_SECRET_ACCESS_KEY_HERE"
}

resource "aws_instance" "test" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name

  tags = {
    Name = "test"
  }
}