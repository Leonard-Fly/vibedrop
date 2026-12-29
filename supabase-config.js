// VibeDrop 云端数据库配置（Supabase）
// 在 Supabase Dashboard -> Project Settings -> API 中复制 Project URL 和 anon/publishable key 填入下方。
// 注意：anon key 是公开前端密钥，数据安全由 supabase/schema.sql 中的 RLS 策略保障；切勿填入 service_role 密钥！
window.VIBEDROP_SUPABASE_CONFIG = {
  url: 'https://qaxrorrkejlqbzodgmux.supabase.co/rest/v1/',
  anonKey: 'sb_publishable_3LVZyjeMFqdPrqd2wQr2qQ_rruGJWBk'
};
