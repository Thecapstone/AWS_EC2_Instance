data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd/*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  tags = {
    Name = "terraform-web-server"
    Environment = "dev"
    Project = "SCA-IaC"
    Owner = "Thecapstone
  }
}

output "instance_detail" {
    value = aws_instance.web.id
}