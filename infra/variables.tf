variable "aws_region" {
  description = "Región de AWS donde se despliegan los recursos"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Entorno de despliegue"
  type        = string
}

variable "name" {
  description = "Nombre base del proyecto"
  type        = string
}

variable "memory_size" {
  description = "Memoria en MB para la función Lambda"
  type        = number
  default     = 128
}

variable "architectures" {
  description = "Arquitectura de Lambda: arm64 o x86_64"
  type        = list(string)
  default     = ["arm64"]
}
