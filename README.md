<div align="center">

# 🚀 ZapretLauncher Linux

### **Удобный и производительный лаунчер для автоматической настройки и управления обходом блокировок Zapret (YouTube, Discord) в Linux**

[![Версия](https://img.shields.io/github/v/release/Aikiovade/ZapretLauncher-Linux?style=for-the-badge&color=7289da&label=Версия)](https://github.com/Aikiovade/ZapretLauncher-Linux/releases/latest)
[![ОС](https://img.shields.io/badge/ОС-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=white)](https://github.com/Aikiovade/ZapretLauncher-Linux)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![Загрузки](https://img.shields.io/github/downloads/Aikiovade/ZapretLauncher-Linux/total?style=for-the-badge&color=brightgreen)](https://github.com/Aikiovade/ZapretLauncher-Linux/releases)
[![Лицензия](https://img.shields.io/github/license/Aikiovade/ZapretLauncher-Linux?style=for-the-badge)](./LICENSE)

</div>

---

## 🌟 Возможности ZapretLauncher Linux

- ⚡ **Быстрый запуск и смена стратегий:** Включение службы в один клик и мгновенное переключение стратегий обхода без перезапуска.
- 🛡️ **systemd service:** Обход работает как независимый сервис `zapret` — стартует при загрузке системы, лаунчер им управляет.
- 🛡️ **Авто-рестарт (Watchdog):** Фоновый мониторинг работы — если служба обхода закроется, лаунчер сам перезапустит её.
- 🌐 **Детектор обхода (Bypass Check):** Наглядный статус подключения (`✓ WORK` / `✗ FAIL`) для проверки работы соединения.
- 💻 **Мини-оверлей (Compact Mode):** Компактное окно `220x50` поверх всех окон для быстрой работы.
- 📊 **Мониторинг ресурсов (HUD):** Отображение загрузки процессора, оперативной памяти, пинга, времени работы и статистики запусков.
- 🔄 **Автоматическое обновление:** Онлайн-проверка версий и установка обновлений с индикатором прогресса загрузки (`%`).
- 🎨 **Темы и Мультиязычность:** Различные варианты оформления интерфейса и поддержка двух языков (RU / EN).
- 📁 **Экспорт / Импорт:** Сохранение и загрузка настроек лаунчера в один клик.

---

## 🚀 Быстрый старт

1. Установите зависимости: `sudo apt install python3-tk iptables ipset` и `pip install customtkinter psutil pystray pillow`
2. Скопируйте папку проекта в домашний каталог (или распакуйте релиз).
3. Запустите: `python3 zapret_new.py` (нужны права на управление службой — настройте NOPASSWD для `systemctl stop/start/restart zapret`).
4. Включите обход нажатием на центральную кнопку и выберите рабочую стратегию.

> При первом запуске лаунчер сам создаст systemd-службу `zapret` и включит автозапуск при входе в систему.

---

## ⌨️ Горячие клавиши

- `Ctrl + Shift + Z` — Включение / Выключение обхода.
- `Клик на версию` — История изменений («Что нового»).
- `Колёсико мыши` — Прокрутка списка доступных стратегий.

---

## ❤️ Благодарности и Авторство

- **[bol-van/zapret](https://github.com/bol-van/zapret)** — создатель оригинальной утилиты `zapret`.
- **[Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube)** — автор набора стратегий.
- **[Aikiovade/ZapretLauncher](https://github.com/Aikiovade/ZapretLauncher)** — автор GUI-лаунчера (Windows-версия, от которой сделан Linux-порт).
