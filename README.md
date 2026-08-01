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

### 1. Установите зависимости

**Ubuntu / Debian:**
```bash
sudo apt update
sudo apt install -y python3 python3-tk python3-pip iptables ipset unzip
pip install customtkinter psutil pystray pillow
```

**Arch Linux / Manjaro:**
```bash
sudo pacman -S --needed python tk python-pip iptables ipset unzip
pip install customtkinter psutil pystray pillow
```

> Если pip ругается на «externally managed environment» — добавьте флаг `--break-system-packages`.

### 2. Скачайте и распакуйте релиз

```bash
cd ~
wget https://github.com/Aikiovade/ZapretLauncher-Linux/releases/download/v1.1/ZapretLauncher-Linux-1.1.zip
unzip ZapretLauncher-Linux-1.1.zip -d ZapretLauncher-Linux
cd ZapretLauncher-Linux
```

### 3. Установите скрипт iptables (обязательно)

Служба запускает его при старте/остановке:
```bash
sudo cp zapret_iptables.sh /opt/zapret_iptables.sh
sudo chmod +x /opt/zapret_iptables.sh
```

### 4. Разрешите лаунчеру управлять службой без пароля

Создайте файл (замените `username` на ваше имя пользователя):
```bash
sudo visudo -f /etc/sudoers.d/zapret
```
и вставьте:
```
username ALL=(ALL) NOPASSWD: /usr/bin/systemctl stop zapret, /usr/bin/systemctl start zapret, /usr/bin/systemctl restart zapret, /usr/bin/systemctl enable zapret, /usr/bin/systemctl disable zapret, /usr/bin/systemctl daemon-reload, /usr/bin/cp /tmp/zapret_unit_* /etc/systemd/system/zapret.service, /usr/bin/pkill -f nfqws, /usr/bin/pkill -f tg-ws-proxy, /usr/bin/bash /opt/zapret_iptables.sh *
```

### 5. Запустите

```bash
python3 zapret_new.py
```

Нажмите центральную кнопку, чтобы включить обход, и выберите рабочую стратегию. При первом запуске лаунчер сам создаст systemd-службу `zapret`.

### 6. Автозапуск (опционально)

Включите переключатель автозапуска в настройках лаунчера — он создаст `~/.config/autostart/Zapret.desktop`, и приложение будет стартовать вместе с входом в систему (обход при этом работает независимо как systemd-служба).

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
