# 1. создаемс 3 диска
resource "yandex_compute_disk" "extra" {
  count = 3
  name  = "extra-disk-${count.index + 1}"
  size  = 1 # 1 Гб
  zone  = var.default_zone
  type  = "network-hdd"
}

# 2. создаемс ВМ storge 
resource "yandex_compute_instance" "storage" {
  name        = "storage"
  platform_id = "standard-v3"
  zone        = var.default_zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.my_image.id
      size     = 10
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    security_group_ids = [yandex_vpc_security_group.example.id]
    nat                = true 
  }

  # 3.  подключаем эти созданные диски
  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.extra # Берем список наших дисков
    content {
      disk_id     = secondary_disk.value.id # Подключаем по ID
      auto_delete = true
    }
  }

  metadata = {
    ssh-keys = "ubuntu:${local.ssh_key}"
  }

  scheduling_policy {
    preemptible = true
  }
}