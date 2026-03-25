# V2Ray VPN на Render.com

## Структура репо
```
├── Dockerfile     # Образ сервера
├── config.json    # Конфиг V2Ray
└── README.md
```

---

## 1. Деплой на Render

1. Залей эти файлы в **новое GitHub репо** (можно приватное)
2. Зайди на [render.com](https://render.com) → **New** → **Web Service**
3. Подключи GitHub репо
4. Настройки:
   - **Environment:** `Docker`
   - **Region:** `Frankfurt (EU Central)` — ближе к Латвии
   - **Instance Type:** `Free`
5. Нажми **Deploy Web Service**

Подожди 2-3 минуты пока задеплоится.

6. После деплоя скопируй URL вида:
   `https://your-app-name.onrender.com`

---

## 2. Настройка V2RayN на Windows

1. Скачай V2RayN: https://github.com/2dust/v2rayN/releases/latest
   - Файл: `v2rayN-With-Core.zip`
2. Распакуй и запусти `v2rayN.exe`
3. Нажми **Servers** → **Add VMess server**
4. Заполни поля:

| Поле | Значение |
|------|----------|
| Address | `your-app-name.onrender.com` |
| Port | `443` |
| UUID | `ae757aeb-7f44-415a-985e-136b57c669a3` |
| AlterID | `0` |
| Security | `auto` |
| Network | `ws` |
| Path | `/v2ray` |
| TLS | `tls` |

5. Нажми **OK** → ПКМ на сервере → **Set as active server**
6. Внизу выбери режим: **System Proxy** → **Set system proxy**

---

## 3. Настройка V2RayNG на Android

1. Установи V2RayNG из Google Play
2. Нажми **+** → **Input config manually** → **VMess**
3. Заполни те же поля что и для Windows (таблица выше)
4. Нажми галочку вверху → подключись

---

## Проверка

Зайди на https://2ip.ru — должен показать IP из Германии (Frankfurt).

---

## Важно

- Render Free останавливает сервис после **15 минут неактивности**
- При первом подключении после паузы подождёт 30-60 секунд пока поднимется
- Трафик: 750 часов/месяц бесплатно (хватает на 1 сервис)
