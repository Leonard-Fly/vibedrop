// VibeDrop 云端数据库配置（Supabase）
// 只有正式域名会连接正式数据库；本地开发、预览站和 fork 不会读写线上数据。
// 本地想连自己的 Supabase：复制 supabase-config.example.js 为 supabase-config.local.js 并填写，不配置则为本地演示模式。
// Fork 后部署到自己的域名：把下面的 host、url、anonKey 换成你自己的。
// 注意：anon/publishable key 是公开前端密钥，数据安全由 supabase/schema.sql 中的 RLS 策略保障；切勿填入 service_role 或 secret 密钥！
(function () {
  const PRODUCTION = {
    host: 'vibe.recodot.app',
    url: 'https://qaxrorrkejlqbzodgmux.supabase.co',
    anonKey: 'sb_publishable_3LVZyjeMFqdPrqd2wQr2qQ_rruGJWBk'
  };
  const host = location.hostname;
  if (host === PRODUCTION.host) {
    window.VIBEDROP_SUPABASE_CONFIG = { url: PRODUCTION.url, anonKey: PRODUCTION.anonKey };
  } else if (host === 'localhost' || host === '127.0.0.1') {
    // 同步加载，确保主脚本运行前配置已就绪；文件不存在时控制台的 404 可以忽略
    document.write('<script src="./supabase-config.local.js"><\/script>');
  }
})();
