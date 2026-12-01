resource "yandex_compute_instance" "db" {
  
  for_each = { for vm in var.each_vm : vm.vm_name => vm }

  name        = each.value.vm_name # Будет "main" и "replica"
  platform_id = "standard-v3"
  zone        = var.default_zone

  resources {
    cores  = each.value.cpu
    memory = each.value.ram
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.my_image.id
      size     = each.value.disk_volume
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    security_group_ids = [yandex_vpc_security_group.example.id] # Твоя ГБ
    nat                = true 
  }

  metadata = {
    ssh-keys = "ubuntu:${local.ssh_key}"
  }

  scheduling_policy {
    preemptible = true
  }
}