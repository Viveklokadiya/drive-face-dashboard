# Step 2 baseline: read-only discovery of existing infra.
# No resources are created in this step.

data "aws_instance" "current" {
  instance_id = var.instance_id
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default_in_vpc" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

locals {
  current_sg_ids = data.aws_instance.current.vpc_security_group_ids
}
