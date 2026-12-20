# Maincast CS Highlights

31-day Counter-Strike 2 highlights calendar with a Supabase-backed admin page.

## Files
- \`index.html\` — public calendar.
- \`admin.html\` — admin login and clip editor.
- \`config.js\` — public Supabase Project URL and publishable key.
- \`config.example.js\` — safe config template.
- \`clips.json\` — optional fallback/demo data.
- \`supabase/schema.sql\` — database schema and row-level security.

## Supabase configuration
1. Copy \`config.example.js\` to \`config.js\`.
2. Set \`supabaseUrl\` to your Supabase Project URL.
3. Set \`publishableKey\` to your Supabase publishable key (\`sb_publishable_...\`) or legacy anon key.
4. Do not put the secret or service_role key in the browser.
5. Make sure your admin user UUID is present in \`public.admin_users\`.

## Usage
- Public calendar: \`/\`
- Admin panel: \`/admin.html\`
- Admin panel uses Supabase Auth email/password and calls \`public.is_admin()\`.
- Public view reads only rows visible under the RLS select policy.
- Admin can edit clip title, source type, URL, description, availability date, and hidden status.

## Twitch
Twitch embeds use the actual deployed page hostname in the \`parent\` query parameter.

## Security / remaining work
- Publishable key is designed for browser use; RLS is the security boundary.
- Never put service_role / secret keys into HTML or JavaScript.
- Per-clip passcode validation is not yet enabled; it must be implemented through a server-side Supabase Edge Function or carefully rate-limited server RPC. \`requires_code\` rows are not returned to public visitors by RLS.
- The opened counter is stored locally in each visitor's browser.
