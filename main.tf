provider "aws" {
    region = "eu-west-1"


}

variable vpc_cidr_block {}
variable subnet_cidr_block {}

resource "aws_vpc" "developmemt-vpc" {
    cidr_block = var.vpc_cidr_block
}

resource "aws_subnet" "dev-aws_subnet-1" {
    vpc_id = aws_vpc.developmemt-vpc.id
    cidr_block = var.subnet_cidr_block
    availability_zone = "eu-west-1a"
}

data "aws_vpc" "existing-vpc" {
    default = true
}

resource "aws_subnet" "dev-subnet-2" {
    vpc_id = data.aws_vpc.existing-vpc.id
    cidr_block = "172.31.128.0/18"
    availability_zone = "eu-west-1b"
}