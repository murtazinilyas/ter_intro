terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
    }
    docker = {
      source  = "kreuzwerker/docker"
    }
  }
  
  required_version = ">=0.13"
}

provider "yandex" {
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
}

provider "docker" {
  host      = "ssh://user@${yandex_compute_instance.sdvps-ter-mia.network_interface.0.nat_ip_address}"
  ssh_opts  = ["-i", "~/.ssh/muriakey", "-o", "StrictHostKeyChecking=no", "-o", "UserKnownHostsFile=/dev/null"]
}
