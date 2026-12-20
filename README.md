# Maincast CS Highlights

Публічний календар із 31 віконцем для CS2-хайлайтів.

## Поточна структура
- \`index.html\` — клієнтська сторінка календаря.
- \`clips.json\` — початкові демонстраційні дані.
- \`supabase/schema.sql\` — початкова схема БД, політики RLS та 31 слот.

## Supabase setup
1. Створи Supabase-проєкт на Free plan.
2. Відкрий SQL Editor → New query.
3. Скопіюй і виконай увесь файл \`supabase/schema.sql\`.
4. У Authentication створи користувача адміністратора (email + password).
5. Після створення користувача додай його UUID у \`public.admin_users\` через SQL Editor:
   \`insert into public.admin_users (user_id) values ('AUTH-USER-UUID');\`
6. Для браузерного клієнта використовуй тільки Project URL і publishable key (\`sb_publishable_...\`). Ніколи не додавай secret key / service_role до HTML, GitHub або повідомлень.

## Безпека
- Public RLS policy дозволяє читати лише вже опубліковані, не приховані кліпи без коду.
- Тільки користувачі з \`public.admin_users\` можуть створювати, редагувати й видаляти кліпи.
- Коди доступу зберігаються окремо в схемі \`private\`; їхню перевірку треба виконувати серверною функцією, не відкривати хеші публічному клієнту.
- Supabase Free projects можуть призупинятися після тижня низької активності.

## Cloudflare
Сайт зараз доступний на \`maincast-cs-highlights.kingbarrett96.workers.dev\`. У Worker автоматично використовується фактичний hostname у параметрі Twitch \`parent\`.
