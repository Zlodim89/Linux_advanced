#!/bin/bash
# Скрипт настройки NFS-клиента
# Выполнять от root на клиенте (192.168.100.234)

# Установка пакета NFS-клиента
apt install -y nfs-common

# Добавление строки монтирования в /etc/fstab
# noauto + x-systemd.automount: монтирование при первом обращении к /mnt
echo "192.168.100.233:/srv/share/ /mnt nfs vers=3,noauto,x-systemd.automount 0 0" >> /etc/fstab

# Перезагрузка конфигурации systemd
systemctl daemon-reload

# Перезапуск target удалённых ФС, чтобы применился automount
systemctl restart remote-fs.target

# Обращение к /mnt запускает фактическое монтирование NFS
cd /mnt

# Проверка успешности монтирования
mount | grep mnt

# Переход в каталог upload на смонтированном ресурсе
cd /mnt/upload

# Проверка наличия файла, созданного на сервере
ls -l check_file

# Создание тестового файла на клиенте
touch client_file

# Проверка, что файл успешно создан
ls -l client_file
