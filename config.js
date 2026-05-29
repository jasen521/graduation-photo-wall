// 盛夏硕果·毕业照片星球 配置文件
// 1. 先在 Supabase 执行 supabase_setup.sql
// 2. 把下面两个值替换成你的 Supabase Project URL 和 anon public key
// 3. 部署到 Vercel / Netlify / GitHub Pages 后，把 UPLOAD_URL 改成你的 index.html 公网地址

window.APP_CONFIG = {
SUPABASE_URL:"https://dmqaidfrjuhnuhcvuvkz.supabase.co",
SUPABASE_ANON_KEY:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRtcWFpZGZyanVobnVoY3Z1dmt6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODAwMzQ0MjgsImV4cCI6MjA5NTYxMDQyOH0.SEV29HXbcxnQcj-sfAcoDggy72YRK8j5AKVFvXGbjgY",
  BUCKET: "graduation-photos",
  TABLE: "graduation_photos",
  SITE_URL: "https://graduation-photo-wall.vercel.app",
  MAX_GLOBE_PHOTOS: 52
};


  // 大屏立体照片模型设置
  MAX_GLOBE_PHOTOS: 52,
  DISPLAY_SECONDS: 3,

  // 部署后请改成正式链接，screen.html 会用它生成二维码
  UPLOAD_URL: "https://your-site-url.example/index.html",

  // 主题文案
  THEME_TITLE: "盛夏硕果，路在脚下",
  SUBTITLE: "把这一刻交给云塘，也交给未来的自己",
  SCHOOL: "长沙理工大学交通学院研究生毕业季"
};

window.isConfigured = function isConfigured() {
  const c = window.APP_CONFIG;
  return c && c.SUPABASE_URL && c.SUPABASE_ANON_KEY &&
    !c.SUPABASE_URL.includes("YOUR_PROJECT_ID") &&
    !c.SUPABASE_ANON_KEY.includes("YOUR_SUPABASE");
};
