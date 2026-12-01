resource "local_file" "ansible_inventory" {
  # э
  content = templatefile("${path.module}/templates/hosts.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = values(yandex_compute_instance.db) # values() превращает словарь в список
    storage    = yandex_compute_instance.storage
  })
  filename = "${path.module}/inventory/hosts"
}
