# Step 3: manage existing resources by import (no replacement).

resource "aws_security_group" "app_sg" {
  name        = var.security_group_name
  description = var.security_group_description
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "API internal"
    from_port   = 18000
    to_port     = 18000
    protocol    = "tcp"
    self        = true
  }

  ingress {
    description = "Frontend internal"
    from_port   = 13000
    to_port     = 13000
    protocol    = "tcp"
    self        = true
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [ingress, egress, revoke_rules_on_delete, tags, tags_all]
  }
}

resource "aws_instance" "app" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.app_sg.id]
  associate_public_ip_address = true
  monitoring                  = false
  source_dest_check           = true
  user_data_replace_on_change = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 15
    iops                  = 3000
    throughput            = 125
    encrypted             = false
    delete_on_termination = true
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes = [
      ami,
      key_name,
      subnet_id,
      vpc_security_group_ids,
      associate_public_ip_address,
      source_dest_check,
      monitoring,
      user_data_replace_on_change,
      metadata_options,
      root_block_device,
      credit_specification,
      tags,
      tags_all,
    ]
  }
}
