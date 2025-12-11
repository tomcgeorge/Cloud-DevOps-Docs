resource "aws_security_group" "alb_sg" {
  vpc_id      = aws_vpc.my_vpc.id


  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp" 
    cidr_blocks = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
    ipv6_cidr_blocks = ["::/0"]
  }
}

resource "aws_security_group" "web_sg" {
  vpc_id      = aws_vpc.my_vpc.id

 ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp" 
    cidr_blocks = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
    ipv6_cidr_blocks = ["::/0"]
  }
}

resource "aws_security_group" "db_sg" {
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port = 3306
    to_port = 3306
    protocol = "tcp" 
    security_groups = [ aws_security_group.web_sg.id ]
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["xxx.xxx.xxx.xxx/0"] # replace with allowed CIDR
    ipv6_cidr_blocks = ["::/0"]
  }
}