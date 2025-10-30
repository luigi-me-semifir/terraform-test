variable "aws_region" {
  description = "Région AWS où déployer les ressources"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "terraform-demo"
}

variable "environment" {
  description = "Environnement (dev, staging, prod)"
  type        = string
  default     = "dev"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "L'environnement doit être dev, staging ou prod."
  }
}

variable "owner" {
  description = "Propriétaire du projet"
  type        = string
  default     = "DevOps Team"
}

variable "vpc_cidr" {
  description = "CIDR block pour le VPC"
  type        = string
  default     = "10.0.0.0/16"
  
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "Le VPC CIDR doit être un bloc CIDR valide."
  }
}

variable "public_subnet_cidr" {
  description = "CIDR block pour le subnet public"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block pour le subnet privé"
  type        = string
  default     = "10.0.2.0/24"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t2.micro"  # Éligible au Free Tier
}

variable "root_volume_size" {
  description = "Taille du volume root en GB"
  type        = number
  default     = 8
}

variable "ssh_public_key" {
  description = "Clé publique SSH pour l'accès à l'instance"
  type        = string
  # Générer avec : ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform-aws-key
  # Puis copier le contenu de ~/.ssh/terraform-aws-key.pub ici
}

variable "allowed_ssh_cidr" {
  description = "CIDR blocks autorisés pour SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]  # À restreindre en production !
}