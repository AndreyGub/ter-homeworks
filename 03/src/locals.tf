locals {
  # читаем содержимое файла с ключом
  ssh_key = file("~/.ssh/id_ed25519.pub")
}