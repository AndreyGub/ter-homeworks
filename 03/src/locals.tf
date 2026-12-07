locals {
  # Используем переменную 
  ssh_key = file(var.ssh_key_path) 
}
