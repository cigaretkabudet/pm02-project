#!/usr/bin/env bash
# install-arch32.sh — автоматизированная установка ArchLinux 32-bit
# с зеркалами Yandex и сертификатами Yandex Cloud
set -euo pipefail

# ========== Параметры ==========
DISK="${1:-/dev/sda}"
HOSTNAME="${2:-arch32}"
MOUNT_POINT="/mnt"

# ========== Проверки ==========
if [[ $EUID -ne 0 ]]; then
    echo "Ошибка: скрипт должен запускаться от root" >&2
    exit 1
fi

if [[ ! -b "$DISK" ]]; then
    echo "Ошибка: устройство $DISK не найдено" >&2
    exit 1
fi

echo "=== Начало установки ArchLinux 32-bit ==="
echo "Диск: $DISK | Hostname: $HOSTNAME"

# ========== Этап 1: Разметка диска ==========
echo "=== Этап 1: Разметка диска (MBR) ==="
parted -s "$DISK" mklabel msdos
parted -s "$DISK" mkpart primary ext4 1MiB 100%
parted -s "$DISK" set 1 boot on

PART="${DISK}1"
if [[ "$DISK" == *"nvme"* ]]; then
    PART="${DISK}p1"
fi

mkfs.ext4 -F "$PART"
mount "$PART" "$MOUNT_POINT"

# ========== Этап 2: Mirrorlist Yandex ArchLinux32 ==========
echo "=== Этап 2: Настройка mirrorlist ==="
mkdir -p /etc/pacman.d
cat > /etc/pacman.d/mirrorlist <<'MIRROR'
# Yandex mirror for ArchLinux 32-bit
Server = https://mirror.yandex.ru/archlinux32/$repo/os/$arch
MIRROR

echo "Проверка доступности зеркала Yandex..."
if curl -sI "https://mirror.yandex.ru/archlinux32/core/os/i686/" | head -1 | grep -q "200"; then
    echo "Зеркало Yandex доступно"
else
    echo "Предупреждение: зеркало Yandex может быть недоступно" >&2
fi

# ========== Этап 3: Установка базовых пакетов ==========
echo "=== Этап 3: pacstrap ==="
pacstrap "$MOUNT_POINT" \
    base base-devel \
    linux linux-firmware \
    grub os-prober \
    networkmanager sudo vim \
    ca-certificates ca-certificates-utils \
    wget curl

echo "=== Каркас установки завершён ==="
echo "Далее: arch-chroot $MOUNT_POINT"
