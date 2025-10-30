output "vpc_id" {
  description = "ID du VPC créé"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block du VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_id" {
  description = "ID du subnet public"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID du subnet privé"
  value       = aws_subnet.private.id
}

output "internet_gateway_id" {
  description = "ID de l'Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "availability_zones" {
  description = "Zones de disponibilité disponibles"
  value       = data.aws_availability_zones.available.names
}

output "region" {
  description = "Région AWS utilisée"
  value       = var.aws_region
}

output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web_server.id
}

output "instance_public_ip" {
  description = "IP publique de l'instance"
  value       = aws_eip.web_server.public_ip
}

output "instance_private_ip" {
  description = "IP privée de l'instance"
  value       = aws_instance.web_server.private_ip
}

output "ami_id" {
  description = "ID de l'AMI utilisée"
  value       = data.aws_ami.amazon_linux.id
}

output "ssh_command" {
  description = "Commande pour se connecter en SSH"
  value       = "ssh -i ~/.ssh/terraform-aws-key ec2-user@${aws_eip.web_server.public_ip}"
}

output "website_url" {
  description = "URL du site web"
  value       = "http://${aws_eip.web_server.public_ip}"
}