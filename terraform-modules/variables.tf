variable "aws_region" {
  description = "A região onde a infraestrutura será criada"
  type        = string
}

variable "admin_ip" {
  description = "Seu IP pessoal para liberar no Security Group (ex: 203.0.113.10/32)"
  type        = string
  default     = "187.34.30.192/32"
}

variable "allow_ips" {
  description = "Lista de IPs com permissão para acessar a API do Kubernetes"
  type        = list(string)
  default     = ["187.34.30.192/32", "152.249.91.163/32", "152.249.91.164/32"]
}

variable "eks_cluster_name" {
  description = "Nome do Cluster EKS"
  type        = string
}

variable "ecr_repos" {
  description = "Mapa de configurações dos repositórios ECR (Docker)"
  type = map(object({
    identifier = string
  }))
  default = {
    ngo = {
      identifier = "ecr-ngo-service-01"
    }
    donation = {
      identifier = "ecr-donation-service-01"
    }
    volunteer = {
      identifier = "ecr-volunteer-service-01"
    }
  }
}

variable "cache_cluster_name" {
  description = "O nome do cluster de cache ElastiCache"
  type        = string
  default     = "cache-cluster-01"
}

variable "sqs_queue_name" {
  description = "Mapa com os nomes das filas SQS"
  type        = string
  default     = "solidary-donations"
}

variable "dynamodb_table_name" {
  description = "O nome da tabela DynamoDB para armazenar as configurações dos microsserviços"
  type        = string
  default     = "SolidaryTechVolunteers"
}

variable "rds_dbs" {
  description = "Mapa de configurações dos bancos de dados dos microserviços"
  type = map(object({
    identifier = string
    database   = string
  }))
  default = {
    ngo = {
      identifier = "rds-ngo-db-01"
      database   = "ngo_db"
    }
    donation = {
      identifier = "rds-donation-db-01"
      database   = "donation_db"
    }
  }
}

variable "db_user" {
  description = "O nome de usuário do banco de dados PostgreSQL"
  type        = string
}

variable "db_pass" {
  description = "A senha do banco de dados PostgreSQL"
  type        = string
  sensitive   = true
}