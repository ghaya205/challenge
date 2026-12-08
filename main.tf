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
resource "aws_instance" "ec2challenge" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = {
    Name = "challenge"
  }
}
