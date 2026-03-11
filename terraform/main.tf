# 5.1 Amazon Linux AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# 5.2 VPC
resource "aws_vpc" "cyber_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "cyber-vpc"
  }
}

# 5.3 Subnet A
resource "aws_subnet" "subnet_a" {
  vpc_id                  = aws_vpc.cyber_vpc.id
  cidr_block              = var.subnet_a_cidr
  availability_zone       = var.az_a
  map_public_ip_on_launch = false

  tags = {
    Name = "subnet-a"
  }
}

# 5.3 Subnet B
resource "aws_subnet" "subnet_b" {
  vpc_id                  = aws_vpc.cyber_vpc.id
  cidr_block              = var.subnet_b_cidr
  availability_zone       = var.az_b
  map_public_ip_on_launch = false

  tags = {
    Name = "subnet-b"
  }
}

# 5.4 Route table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.cyber_vpc.id

  tags = {
    Name = "private-rt"
  }
}

resource "aws_route_table_association" "subnet_a_assoc" {
  subnet_id      = aws_subnet.subnet_a.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "subnet_b_assoc" {
  subnet_id      = aws_subnet.subnet_b.id
  route_table_id = aws_route_table.private_rt.id
}

# 5.5 Security group mutual SSH
resource "aws_security_group" "mutual_ssh" {
  name        = "mutual-ssh"
  description = "Allow SSH only between subnets"
  vpc_id      = aws_vpc.cyber_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.subnet_a_cidr]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.subnet_b_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mutual-ssh"
  }
}

# 5.6 EC2 NodeA
resource "aws_instance" "node_a" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.subnet_a.id
  vpc_security_group_ids      = [aws_security_group.mutual_ssh.id]
  key_name                    = var.key_name
  associate_public_ip_address = false

  tags = {
    Name = "NodeA"
  }
}

# 5.6 EC2 NodeB
resource "aws_instance" "node_b" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.subnet_b.id
  vpc_security_group_ids      = [aws_security_group.mutual_ssh.id]
  key_name                    = var.key_name
  associate_public_ip_address = false

  tags = {
    Name = "NodeB"
  }
}