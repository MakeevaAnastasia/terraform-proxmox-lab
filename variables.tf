variable "ssh_public_key" {
  description = "Ваш публичный SSH-ключ для входа в ВМ"
  type        = string
  default     = "YOUR SSH PUB" # Пример ключа (замените на свой)
}

variable "password" {
    description = "my password"
    type        = string
    default     = "YOUR PASS"
}