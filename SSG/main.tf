resource "aws_security_group" "web_app" {
    name_prefix = "web-app-"
    description = "Security group for a web app server"

    #Allow HTTP from anywhere on port 80
    ingress {
        description = "HTTP requests on the internet"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_block = ["0.0.0.0/0"]
    }

    #Allow SSH from specified range on port 22
    ingress {
        description = "HTTP requests on the internet"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_block = ["10.0.0.0/8"]
    }

    #Allow all outbound traffic
    egress {
        description = "HTTP requests on the internet"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_block = ["0.0.0.0/0"]
    }

    tags = {
        Name = "terraform-web-sg"
    }
}