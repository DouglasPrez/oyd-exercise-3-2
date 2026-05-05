variable "environment" {
  description = "Entorno de despliegue (ej. dev, prod)"
  type        = string
}

variable "name" {
  description = "Nombre base para los recursos"
  type        = string
}

variable "memory_size" {
  description = "Memoria en MB asignada a la función Lambda"
  type        = number
  default     = 128
}

variable "architectures" {
  description = "Arquitectura del procesador Lambda: arm64 o x86_64"
  type        = list(string)
  default     = ["arm64"]
}
