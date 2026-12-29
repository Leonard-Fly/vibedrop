// 复制为 supabase-config.local.js（已被 .gitignore 忽略），填入你自己的 Supabase 项目信息。
// Copy to supabase-config.local.js (git-ignored) and fill in your own Supabase project.
// 只能用 anon / publishable key，不要填 service_role 或 secret 密钥。
// Use the anon / publishable key only, never service_role or a secret key.
window.VIBEDROP_SUPABASE_CONFIG = {
  url: 'https://YOUR_PROJECT_ID.supabase.co',
  anonKey: 'YOUR_PUBLISHABLE_KEY'
};
