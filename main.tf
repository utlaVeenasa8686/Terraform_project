# Create EC2 instance
provider "aws" { 
  region = var.region
  
}
resource "aws_instance" "ec2_instance" {
  ami           = "ami-0c2b8ca1dad447f8a" # Amazon Linux 2 in us-east-1
  instance_type = var.instance
  
  tags = {
    Name = var.instance_name
  }
}
