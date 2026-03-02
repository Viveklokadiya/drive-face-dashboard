output "current_instance_id" {
  value = data.aws_instance.current.id
}

output "current_instance_type" {
  value = data.aws_instance.current.instance_type
}

output "current_public_ip" {
  value = data.aws_instance.current.public_ip
}

output "current_public_dns" {
  value = data.aws_instance.current.public_dns
}

output "default_vpc_id" {
  value = data.aws_vpc.default.id
}

output "default_subnet_ids" {
  value = data.aws_subnets.default_in_vpc.ids
}

output "current_security_group_ids" {
  value = local.current_sg_ids
}

output "managed_instance_id" {
  value = try(aws_instance.app.id, null)
}

output "managed_security_group_id" {
  value = try(aws_security_group.app_sg.id, null)
}
