# Настройка требуемого провайдера
terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc04"
    }
  }
}

# Секция подключения к кластеру Proxmox через API.
provider "proxmox" {
  pm_tls_insecure = true
  pm_api_url      = "https://YOUR_IP/api2/json" # IP-адрес Proxmox-сервера
  pm_user         = "root@pam"             # Имя пользователя в Proxmox
  pm_password     = var.password
}