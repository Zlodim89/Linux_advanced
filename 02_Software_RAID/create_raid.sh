#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# НАСТРОЙКИ
# =============================================================================
RAID_LEVEL="10"          # <-- МЕНЯТЬ ЗДЕСЬ: можно поставить 0, 1, 5, 6, 10 и т.д.
RAID_DEVICE="/dev/md0"    # имя создаваемого RAID-устройства
CHUNK_SIZE="512K"        # размер чанка (можно менять, если нужно)

echo "=== Поиск незадействованных дисков ==="

# Получаем список всех дисков (без разделов), исключая системный /dev/sda
# Используем lsblk: выводим только имена устройств (например, sdb, sdc)
DISKS=()
while IFS= read -r disk; do
  DISKS+=("$disk")
done < <(lsblk -ndo NAME -e 11 | grep -vE '^sda$|^nvme.*p[0-9]+$|^sd.*[0-9]+$')

if [ ${#DISKS[@]} -eq 0 ]; then
  echo "Не найдено незадействованных дисков (исключён /dev/sda)."
  exit 1
fi

echo "Найдены диски: ${DISKS[*]}"

# Проверка: для RAID10 нужно минимум 4 диска
if [ "$RAID_LEVEL" = "10" ] && [ ${#DISKS[@]} -lt 4 ]; then
  echo "Ошибка: для RAID10 требуется минимум 4 диска, а найдено: ${#DISKS[@]}"
  exit 1
fi

# Если уровень RAID другой — минимальная проверка (для RAID1 достаточно 2, для RAID5/6 — 3+)
if [ "$RAID_LEVEL" = "5" ] && [ ${#DISKS[@]} -lt 3 ]; then
  echo "Ошибка: для RAID5 требуется минимум 3 диска, а найдено: ${#DISKS[@]}"
  exit 1
fi
if [ "$RAID_LEVEL" = "6" ] && [ ${#DISKS[@]} -lt 4 ]; then
  echo "Ошибка: для RAID6 требуется минимум 4 диска, а найдено: ${#DISKS[@]}"
  exit 1
fi

echo "=== Удаление суперблоков на выбранных дисках ==="
for disk in "${DISKS[@]}"; do
  dev="/dev/$disk"
  echo "Обнуляем суперблок на $dev"
  mdadm --zero-superblock --force "$dev" || {
    echo "Предупреждение: не удалось обнулить суперблок на $dev (возможно, его не было)."
  }
done

echo "=== Создание RAID-$RAID_LEVEL ==="
# Собираем список устройств для mdadm: /dev/sdb /dev/sdc ...
DEVICE_LIST=()
for disk in "${DISKS[@]}"; do
  DEVICE_LIST+=("/dev/$disk")
done

# Формируем команду с переменными
mdadm --create --verbose "$RAID_DEVICE" \
  --level="$RAID_LEVEL" \
  --chunk="$CHUNK_SIZE" \
  --raid-devices="${#DISKS[@]}" \
  "${DEVICE_LIST[@]}"

echo "RAID создан. Ждём завершения инициализации (может занять время)..."

echo ""
echo "=== Проверка состояния RAID ==="
cat /proc/mdstat

echo ""
echo "=== Детали массива ==="
mdadm -D "$RAID_DEVICE"

echo ""
echo "Готово."
