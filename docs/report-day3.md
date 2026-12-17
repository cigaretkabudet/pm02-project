# Отчёт за День 3 (Тема 2: Проектирование и разработка ПО)

## Выполнено
1. Изучена модель разработки: индивидуальный метод, итерации по этапам установки.
2. Проанализирована инструкция Yandex Cloud по установке сертификатов.
3. Выявлено несоответствие: инструкция использует `update-ca-certificates` (Debian),
   в Arch используется `trust anchor` + `update-ca-trust extract`.
4. Дописан скрипт (v0.2):
   - загрузка RootCA.pem и IntermediateCA.pem;
   - адаптация под Arch: `trust anchor` + `update-ca-trust extract`;
   - chroot-конфигурация: hostname, locale, timezone, GRUB, NetworkManager.
5. Коммит и push на платформы.

## Технические решения
- `grub-install --target=i386-pc` — для BIOS-систем.
- Сертификаты в `/usr/local/share/ca-certificates/Yandex/`.
