variable "region" {
  description = "Región de AWS de la cuenta de pruebas."
  type        = string
  default     = "us-east-1"
}

variable "security_group_id" {
  description = "ID del Security Group de pruebas donde se propone la regla."
  type        = string
}
