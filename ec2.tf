data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-xpj56jfp-vpc"]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}

data "aws_security_group" "main" {
  filter {
    name   = "group-name"
    values = ["cmtr-xpj56jfp-sg"]
  }

  vpc_id = data.aws_vpc.main.id
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "ec2" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  subnet_id = data.aws_subnets.public.ids[0]

  vpc_security_group_ids = [
    data.aws_security_group.main.id
  ]

  key_name = aws_key_pair.keypair.key_name

  associate_public_ip_address = true

  tags = {
    Name    = "cmtr-xpj56jfp-ec2"
    Project = "epam-tf-lab"
    ID      = "cmtr-xpj56jfp"
  }
}