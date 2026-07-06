# Configuração do provedor AWS
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # Região da Virgínia do Norte
}

# Criação da Máquina Virtual (Instância EC2)
resource "aws_instance" "servidor_web" {
  ami           = "ami-0c7217cdde317cfec" # ID padrão para o Ubuntu 22.04 LTS nesta região
  instance_type = "t2.micro"             # Tipo de máquina elegível para o nível gratuito

  tags = {
    Name = "Lab-Terraform-Docker"
  }
}
