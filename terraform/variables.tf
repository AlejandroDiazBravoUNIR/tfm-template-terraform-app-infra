variable "environment_name" {
  type        = string
  description = "Nombre del entorno (creado por el autoservicio 1)."
}

variable "app_name" {
  type        = string
  description = "Nombre de la aplicación."
}

variable "aws_region" {
  type        = string
  description = "Región AWS."
}

variable "container_port" {
  type        = number
  description = "Puerto en el que escucha el contenedor (se publica con el mismo número en el host)."
}

variable "instance_type" {
  type        = string
  description = "Tipo de instancia EC2 (debe estar cubierto por tu plan gratuito de AWS)."
  default     = "t3.micro"
}

variable "task_cpu" {
  type        = number
  description = "Unidades de CPU reservadas para el contenedor."
  default     = 256
}

variable "task_memory" {
  type        = number
  description = "Memoria (MiB) reservada para el contenedor."
  default     = 256
}

variable "state_bucket" {
  type        = string
  description = "Bucket con el estado remoto (lo inyecta el workflow como TF_VAR_state_bucket)."
}
