###cloud vars
variable "token" {
  type        = string
  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}
### переменные для виртуальных машин
variable "vm_image_id" {
  type        = string
  description = "ID образа ОС"
  # ВСТАВЬ СЮДА ТОТ ID, КОТОРЫЙ НАШЕЛ В ШАГЕ 0!
  default     = "f2e2apqlakahi25fea3v" 
}

# конфиг для вебок
variable "vm_web" {
  type = object({
    platform_id = string
    cores       = number
    memory      = number
    disk_size   = number
    preemptible = bool
  })
  default = {
    platform_id = "standard-v3"
    cores       = 2
    memory      = 2
    disk_size   = 10
    preemptible = true
  }
}

# конфиг для сервера хранения (storage)
variable "vm_storage" {
  type = object({
    platform_id = string
    cores       = number
    memory      = number
    disk_size   = number
    preemptible = bool
  })
  default = {
    platform_id = "standard-v3"
    cores       = 2
    memory      = 2
    disk_size   = 10
    preemptible = true
  }
}

# настройки для доп дисков
variable "extra_disk" {
  type = object({
    count = number
    size  = number
    type  = string
  })
  default = {
    count = 3
    size  = 1
    type  = "network-hdd"
  }
}

# моя переменная для баз данных 
variable "each_vm" {
  type = list(object({
    vm_name     = string
    cpu         = number
    ram         = number
    disk_volume = number
  }))
  default = [
    { vm_name = "main", cpu = 2, ram = 4, disk_volume = 10 },
    { vm_name = "replica", cpu = 2, ram = 2, disk_volume = 8 }
  ]
}

# путь к ssh 
variable "ssh_key_path" {
  type        = string
  description = "путь к публичному SSH-ключу"
  default     = "~/.ssh/id_ed25519.pub"  # исправил вот эту строчку 
} 
