# Домашнее задание к занятию «Управляющие конструкции в коде Terraform» Губайдуллин Андрей Фаритович

### Цели задания

1. Отработать основные принципы и методы работы с управляющими конструкциями Terraform.
2. Освоить работу с шаблонизатором Terraform (Interpolation Syntax).

------

### Чек-лист готовности к домашнему заданию

1. Зарегистрирован аккаунт в Yandex Cloud. Использован промокод на грант.
2. Установлен инструмент Yandex CLI.
3. Доступен исходный код для выполнения задания в директории [**03/src**](https://github.com/netology-code/ter-homeworks/tree/main/03/src).
4. Любые ВМ, использованные при выполнении задания, должны быть прерываемыми, для экономии средств.

------

### Внимание!! Обязательно предоставляем на проверку получившийся код в виде ссылки на ваш github-репозиторий!
Убедитесь что ваша версия **Terraform** ~>1.12.0
Теперь пишем красивый код, хардкод значения не допустимы!
------

### Задание 1

1. Изучите проект.
2. Инициализируйте проект, выполните код. 


Приложите скриншот входящих правил «Группы безопасности» в ЛК Yandex Cloud .

### Ответ: 
<img width="1277" height="509" alt="image" src="https://github.com/user-attachments/assets/fec00536-eeb3-49b2-9175-4d0dc7412696" />

<img width="1125" height="631" alt="image" src="https://github.com/user-attachments/assets/ffb8d29e-71c3-4b5d-9d9a-58275e08299c" />

<img width="1248" height="638" alt="image" src="https://github.com/user-attachments/assets/492c968e-02a3-4db1-a585-fc01d4ae0251" />

------

### Доработка №1:   Удалил файл из отслеживания git 
 
git rm --cached 03/src/netology.json
<img width="793" height="61" alt="image" src="https://github.com/user-attachments/assets/45ae16f2-47c4-43ff-a6b4-ca8edea3ad68" />

далее добавлю его в .gitignore.   в корне репы добавлю туда строку:

netology.json
*.json

 ### Доработка №2:   key_path ссылается на netology.json
Я случайно скопировали не ту строку, когда настраивал переменные. Переменная ssh_key_path должна указывать на публичный ssh-ключ, а не на файл сервисного аккаунта, я все понял. 

исправил так: 
 # путь к ssh 
variable "ssh_key_path" {
  type        = string
  description = "путь к публичному SSH-ключу"
  default     = "~/.ssh/id_ed25519.pub"  # исправил вот эту строчку 
} 


### Задание 2

1. Создайте файл count-vm.tf. Опишите в нём создание двух **одинаковых** ВМ  web-1 и web-2 (не web-0 и web-1) с минимальными параметрами, используя мета-аргумент **count loop**. Назначьте ВМ созданную в первом задании группу безопасности.(как это сделать узнайте в документации провайдера yandex/compute_instance )
2. Создайте файл for_each-vm.tf. Опишите в нём создание двух ВМ для баз данных с именами "main" и "replica" **разных** по cpu/ram/disk_volume , используя мета-аргумент **for_each loop**. Используйте для обеих ВМ одну общую переменную типа:
```
variable "each_vm" {
  type = list(object({  vm_name=string, cpu=number, ram=number, disk_volume=number }))
}
```  
При желании внесите в переменную все возможные параметры.
3. ВМ, описанные в файле count-vm.tf, должны создаваться после ВМ, описанных в файле for_each-vm.tf.
4. Используйте функцию file в local-переменной для считывания ключа ~/.ssh/id_rsa.pub и его последующего использования в блоке metadata, взятому из ДЗ 2.
5. Инициализируйте проект, выполните код.

### Ответ: 

### Доработка  
В задании я отработал использование мета-аргументов  count  и  for_each
1. в файле count-vm.tf создал две одинаковые VM web-1 и web-2 с мин. параметрами. Имя формируется как `"web-${count.index + 1}"`, чтобы  не создаалась  web-0 . VM назначена группа безопасности из Задания 1 через параметр `security_group_ids = [yandex_vpc_security_group.example.id]
<img width="780" height="660" alt="image" src="https://github.com/user-attachments/assets/b32107b3-4c0a-4547-ad2c-bfd450f555af" />

2. в файле `for_each-vm.tf` созданы две ВМ для БД (`main` и `replica`), разных по CPU/RAM/диску, используя `for_each` и общую переменную `each_vm`.
   <img width="802" height="652" alt="image" src="https://github.com/user-attachments/assets/20c9af61-1d2d-44ed-ac54-93397828f596" />

4. с помощью `depends_on = [yandex_compute_instance.db]` в `count-vm.tf` настроил создание веб-серверов строго после баз данных.
5. SSH-ключ читается в `locals.tf` через функцию `file(var.ssh_key_path)` и передается в `metadata`.
<img width="537" height="236" alt="image" src="https://github.com/user-attachments/assets/f691a96b-cb9b-45ad-8109-25fef04464f3" />

------

### Задание 3

1. Создайте 3 одинаковых виртуальных диска размером 1 Гб с помощью ресурса yandex_compute_disk и мета-аргумента count в файле **disk_vm.tf** .
2. Создайте в том же файле **одиночную**(использовать count или for_each запрещено из-за задания №4) ВМ c именем "storage"  . Используйте блок **dynamic secondary_disk{..}** и мета-аргумент for_each для подключения созданных вами дополнительных дисков.

------
### Доработка 

в файле disk_vm.tf:
1. Создал 3 одинаковых доп диска по 1 Гб с помощью ресурса yandex_compute_disk и мета-аргумента count = 3
   <img width="636" height="660" alt="image" src="https://github.com/user-attachments/assets/e567a502-c68f-48cd-add8-deec249cd7f8" />

3. создана одиночная VM с именем storage
4. для подключения доп дисков к VM storage использован блок dynamic "secondary_disk" и мета-аргумент for_each, который итерируется по созданным дискам `yandex_compute_disk.extra`.
------
### Задание 4

1. В файле ansible.tf создайте inventory-файл для ansible.
Используйте функцию tepmplatefile и файл-шаблон для создания ansible inventory-файла из лекции.
Готовый код возьмите из демонстрации к лекции [**demonstration2**](https://github.com/netology-code/ter-homeworks/tree/main/03/demo).
Передайте в него в качестве переменных группы виртуальных машин из задания 2.1, 2.2 и 3.2, т. е. 5 ВМ.
2. Инвентарь должен содержать 3 группы и быть динамическим, т. е. обработать как группу из 2-х ВМ, так и 999 ВМ.
3. Добавьте в инвентарь переменную  [**fqdn**](https://cloud.yandex.ru/docs/compute/concepts/network#hostname).
``` 
[webservers]
web-1 ansible_host=<внешний ip-адрес> fqdn=<полное доменное имя виртуальной машины>
web-2 ansible_host=<внешний ip-адрес> fqdn=<полное доменное имя виртуальной машины>

[databases]
main ansible_host=<внешний ip-адрес> fqdn=<полное доменное имя виртуальной машины>
replica ansible_host<внешний ip-адрес> fqdn=<полное доменное имя виртуальной машины>

[storage]
storage ansible_host=<внешний ip-адрес> fqdn=<полное доменное имя виртуальной машины>
```
Пример fqdn: ```web1.ru-central1.internal```(в случае указания переменной hostname(не путать с переменной name)); ```fhm8k1oojmm5lie8i22a.auto.internal```(в случае отсутвия перменной hostname - автоматическая генерация имени,  зона изменяется на auto). нужную вам переменную найдите в документации провайдера или terraform console.
4. Выполните код. Приложите скриншот получившегося файла. 

Для общего зачёта создайте в вашем GitHub-репозитории новую ветку terraform-03. Закоммитьте в эту ветку свой финальный код проекта, пришлите ссылку на коммит.   
**Удалите все созданные ресурсы**.

### Ответ: 

<img width="775" height="211" alt="image" src="https://github.com/user-attachments/assets/b6981172-2449-4771-8b04-3cccc21990e0" />

------
