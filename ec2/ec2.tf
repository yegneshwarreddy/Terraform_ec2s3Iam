variable "instance_type" {}
variable "key_name" {}

resource "aws_instance" "free_ec2" {
  ami           = "ami-0a7cf821b91bcccbc" # Amazon Linux 2 (ap-south-1)
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "FreeTier-EC2"
  }
}

output "ec2_public_ip" {
  value = aws_instance.free_ec2.public_ip
}
