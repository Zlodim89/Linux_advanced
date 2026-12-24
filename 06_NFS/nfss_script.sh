#!/bin/bash
# Скрипт настройки NFS-сервера
# Выполнять от root на сервере (192.168.100.233)

# Установка пакета NFS-сервера
apt install -y nfs-kernel-server

# Проверка слушающих портов NFS (2049/tcp, 2049/udp, 111/tcp, 111/udp)
ss -tnplu

# Создание экспортируемой директории и подкаталога upload
mkdir -p /srv/share/upload

# Назначение владельца nobody:nogroup на директорию /srv/share
chown -R nobody:nogroup /srv/share

# Выдача прав 0777 на подкаталог upload
chmod 0777 /srv/share/upload

# Запись конфигурации экспорта в /etc/exports
# Клиенту 192.168.100.234 разрешён доступ rw, sync, root_squash
cat << EOF > /etc/exports
/srv/share 192.168.100.234/32(rw,sync,root_squash)
EOF

# Применение экспорта
exportfs -r

# Проверка экспортированной директории
exportfs -s

# Создание тестового файла для проверки репликации
touch /srv/share/upload/check_file
