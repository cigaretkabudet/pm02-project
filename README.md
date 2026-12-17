# Автоматизированная установка ArchLinux 32-bit с сертификатами Yandex

## Аннотация
Bash-скрипт для автоматизации развёртывания ArchLinux 32-bit (i686)
с настройкой зеркал Yandex и установкой корневых сертификатов Yandex Cloud.

## Требования
- VirtualBox / QEMU
- ISO ArchLinux 32-bit (i686) с archlinux32.org
- Доступ к mirror.yandex.ru/archlinux32/
- 512 MB RAM, 8 GB диска

## Использование
1. Загрузиться с ISO ArchLinux 32-bit
2. Скопировать скрипт в live-среду
3. `bash install-arch32.sh /dev/sda arch32`

## Этапы
1. Разметка диска (MBR, ext4)
2. Mirrorlist на Yandex ArchLinux32
3. pacstrap базовых пакетов
4. Сертификаты Yandex (trust anchor)
5. Базовая конфигурация (hostname, locale, GRUB, NetworkManager)

## Статус
- [x] Структура репозитория
- [ ] Каркас скрипта
- [ ] Сертификаты
- [ ] Тестирование в VM
- [ ] Руководство системного программиста
