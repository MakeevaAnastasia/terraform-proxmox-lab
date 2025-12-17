#определяем id, имя ВМ, целевой сервер и ресурсы ВМ.
resource "proxmox_vm_qemu" "gitlab" {
  vmid = 180
  name = "my-first-vm"
  target_node = "proxmox"
  agent = 1
  cpu {
    type = "qemu64"  # используем эмуляцию CPU без VT-x/AMD-V
    cores = 2
  }
  bios = "seabios"
  memory = 1024
  boot = "order=scsi0"
  clone = "makeeva" # указываем с какого шаблона клонируем
  full_clone = true
  scsihw = "virtio-scsi-single"
  vm_state = "running"
  automatic_reboot = true
  ciupgrade = true
  kvm = false # отключаем KVM
  nameserver = ""
  ipconfig0 = "ip=192.168.0.180/24,gw=192.168.0.1"
  skip_ipv6 = true
  ciuser = "makeeva"
  cipassword = "1"
  sshkeys = var.ssh_public_key

  serial {
    id = 0
  }
  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"
          size = "32G"
        }
      }
    }
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }
  network {
    id = 0
    bridge = "vmbr0"
    model = "virtio"
  }
}