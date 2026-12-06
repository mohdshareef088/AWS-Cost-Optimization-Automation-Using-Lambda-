
provider "aws" {
  # Configuration options
}
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}


resource "aws_instance" "testec2-1" {
  ami                    = "ami-0c4c0d31978150116"
  instance_type          = "t3.micro"
  vpc_security_group_ids = ["sg-0e7fae250d227618f"]
  count                  = 2
  key_name               = "testkey"

  tags = {
    Name        = "testec2-1"
    Environment = "dev"
    AutoStop    = "true"
  }
}


resource "aws_db_instance" "testsqldatabase" {
  allocated_storage    = 20
  db_name              = "testsqldatabase"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t4g.micro"
  username             = "admin"
  password             = "admin1234"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true

  tags = {
    Name     = "testsqldatabase"
    AutoStop = "true"
  }
}

resource "aws_ebs_volume" "testvol-1" {
  availability_zone = "ap-southeast-2a"
  size              = 10

  tags = {
    Name     = "testvol-1"
    AutoStop = "true"
  }
}

resource "aws_ebs_snapshot" "testsnapshot-1" {
  volume_id = aws_ebs_volume.testvol-1.id

  tags = {
    Name     = "testsnapshot-1"
    AutoStop = "true"
  }
}

