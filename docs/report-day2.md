# Отчёт за День 2 (Тема 1: Анализ проектной и технической документации)

## Выполнено
1. Изучены основы разработки ПО: процесс, методология, участники.
2. Проанализирована документация ArchLinux 32-bit (archlinux32.org).
3. Определено зеркало Yandex для 32-bit ветки: `mirror.yandex.ru/archlinux32/`.
4. Написан каркас скрипта (v0.1):
   - проверка прав root и наличия диска;
   - разметка MBR + ext4;
   - запись mirrorlist на Yandex ArchLinux32;
   - pacstrap базовых пакетов.
5. Коммит и push на 4 платформы.

## Источники
- ArchLinux 32-bit: https://archlinux32.org
- Зеркала: https://mirror.yandex.ru/archlinux32/
