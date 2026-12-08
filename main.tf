#ghaya
terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

  }

  backend "s3" {
    bucket       = "tfstate-challenge-2026"
    key          = "challenge/terraform.tfstate"
    region       = "us-east-1"
    profile      = "challenge"
    use_lockfile = true

  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "challenge"
}

resource "aws_db_instance" "my_db" {
  allocated_storage    = 10
  db_name              = "mydb"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  username             = "foo"
  password             = "foobarbaz"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true
}
resource "aws_db_snapshot" "mydb_snapshot" {
  db_instance_identifier = aws_db_instance.my_db.identifier
  db_snapshot_identifier = "mydbsnapshot1234"
}
#meys
resource "aws_instance" "ec2challenge" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = {
    Name = "challenge"
  }
}

# ---------- Maryem ----------
resource "aws_vpc" "maryem_vpc" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name  = "maryem-vpc"
    Owner = "maryem"
  }
}

resource "aws_subnet" "maryem_subnet" {
  vpc_id                  = aws_vpc.maryem_vpc.id
  cidr_block              = "10.10.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name  = "maryem-subnet"
    Owner = "maryem"
  }
}

output "maryem_vpc_id" {
  value = aws_vpc.maryem_vpc.id
}
#--------------nour-------------------
resource "aws_ebs_volume" "nour" {
  availability_zone = "us-east-1b" 
  size              = 1

  tags = {
    Name = "challenge-volume"
  }
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.nour.id
  instance_id = aws_instance.ec2challenge.id
}