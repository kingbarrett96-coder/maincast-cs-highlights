# Maincast CS Highlights

Статичний стартовий сайт календаря на 31 CS2-кліп.

## Деплой на Cloudflare Pages
1. Відкрий **Workers & Pages** у Cloudflare.
2. Обери **Create application** → **Pages** → **Import an existing Git repository**.
3. Підключи GitHub і вибери \`kingbarrett96-coder/maincast-cs-highlights\`.
4. Production branch: \`main\`.
5. Framework preset: **None**.
6. Build command: залиш порожнім.
7. Build output directory: \`/\` (корінь репозиторію).
8. Натисни **Save and Deploy**.

## Налаштування кліпів
Відкрий \`clips.json\` та заміни назви, типи джерела, посилання й описи. Доступні типи:
- \`twitch\` — Twitch Clip URL
- \`youtube\` — YouTube URL
- \`mp4\` — пряме посилання на MP4
- \`link\` — зовнішня сторінка

Twitch embed автоматично отримує поточний домен сторінки через параметр \`parent\`. Тому Twitch перевіряй на опублікованому HTTPS-домені, а не відкриваючи HTML як локальний файл.

## Важливо
Це перший публічний статичний реліз. Лічильник переглядів зберігається у браузері кожного відвідувача. Справжня приватна адмін-панель, коди доступу та спільне збереження змін потребують серверної автентифікації й бази даних; їх буде додано окремим наступним етапом. Не зберігай секретні коди у публічному \`clips.json\`.
