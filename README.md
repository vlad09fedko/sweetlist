# SweetList — запуск через Docker (development)

Проєкт запускається трьома сервісами:

- **client** — React + Vite: http://localhost:3000;
- **server** — Express API: http://localhost:5000;
- **database** — PostgreSQL 16: localhost:5433.

## Запуск

Потрібні Docker Engine та Docker Compose. На Linux запусти з кореня репозиторію:

```bash
chmod +x start-dev.sh
./start-dev.sh
```

Під час запуску сервіс `db-init` дочекається готовності PostgreSQL та виконає `npm run db:sync`. Демонстраційні дані автоматично не додаються.

## Демонстраційні дані (необов'язково)

В іншому терміналі, коли сервер запуститься:

```bash
docker compose -f docker-compose.dev.yaml exec server npm run db:seed
```

Тестові облікові дані після seed:

- `olena@example.com` / `password123`
- `maria@example.com` / `password123`

## Корисні команди

Переглянути стан контейнерів:

```bash
docker compose -f docker-compose.dev.yaml ps
```

Переглянути логи:

```bash
docker compose -f docker-compose.dev.yaml logs -f
```

Переглянути залежності всередині клієнтського контейнера:

```bash
docker compose -f docker-compose.dev.yaml exec client ls -la /app/node_modules
```

Переглянути залежності сервера:

```bash
docker compose -f docker-compose.dev.yaml exec server ls -la /app/node_modules
```

Оновити залежності після зміни `package.json` або `package-lock.json`:

```bash
docker compose -f docker-compose.dev.yaml exec client npm ci
docker compose -f docker-compose.dev.yaml exec server npm ci
```

Зупинити сервіси, залишивши дані PostgreSQL та volumes:

```bash
./stop-dev.sh
```

## Як організовано node_modules

`client` і `server` мають окремі `package.json`, `package-lock.json` та окремі Docker volumes для `node_modules`. Залежності встановлюються через `npm ci` у відповідному контейнері. Якщо volume порожній, команда сервісу встановить залежності перед запуском Vite або сервера.

Порожня папка `client/node_modules` на хості не є ознакою помилки: фактичні залежності зберігаються в Docker volume. Перевіряти їх потрібно командами `docker compose exec ... ls /app/node_modules`.

## Дані та volumes

- `postgres_data` зберігає базу даних;
- `client_node_modules_v2` зберігає залежності клієнта;
- `server_node_modules_v2` зберігає залежності сервера;
- `server/uploads` зберігає завантажені зображення у файловій системі проєкту.

Не використовуй `docker compose down -v`, якщо потрібно зберегти дані PostgreSQL: ця команда видаляє також database volume.

Ця конфігурація призначена для локальної розробки, не для production.
