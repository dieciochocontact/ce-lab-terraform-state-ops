terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "managed" {
  bucket = "dieciocho-state-ops-managed"

  tags = {
    Name      = "Managed Bucket"
    ManagedBy = "Terraform"
  }
}

resource "aws_s3_bucket" "primary" {
  bucket = "dieciocho-state-ops-example1"

  tags = {
    Name = "Example 1"
  }
}

resource "aws_s3_bucket" "example2" {
  bucket = "dieciocho-state-ops-example2"

  tags = {
    Name = "Example 2"
  }
}

resource "aws_s3_bucket" "imported" {
  bucket = "dieciocho-state-ops-unmanaged"

  tags = {
    Name      = "Imported Bucket"
    ManagedBy = "Terraform"
  }
}