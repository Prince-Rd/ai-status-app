variable "host_port" {
  description = "Port on your computer that reaches the app"
  type        = number
  default     = 8080
}

output "url" {
  value = "http://localhost:${var.host_port}/health"
}

