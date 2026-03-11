output "node_a_private_ip" {
  description = "Private IP of NodeA"
  value       = aws_instance.node_a.private_ip
}

output "node_b_private_ip" {
  description = "Private IP of NodeB"
  value       = aws_instance.node_b.private_ip
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.cyber_vpc.id
}