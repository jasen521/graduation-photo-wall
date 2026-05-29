# 盛夏硕果·毕业照片星球：无审核实时上墙版

这是一个可部署的毕业季互动网站包，适合放在签到处或活动现场使用。

## 效果

毕业生扫码打开上传页：

1. 选择毕业照，填写昵称和一句毕业寄语。
2. 点击上传后，手机端弹出“毕业快乐 / 前程似锦 / 一路生花”等祝福语，并有撒花仪式感。
3. 大屏端收到新照片后，照片会先在大屏中央高光展示 3 秒。
4. 3 秒后，照片自动加入背景中的 3D 旋转照片星球。
5. 照片星球最多展示 52 张照片，超过后会替换最早加入的照片。

## 文件说明

- `index.html`：毕业生手机扫码上传页
- `screen.html`：签到处电脑 / 投影 / 大屏展示页
- `config.js`：项目配置文件，需要填写 Supabase 信息和正式访问链接
- `shared.css`：共用视觉样式
- `supabase_setup.sql`：Supabase 数据表、Storage、权限策略初始化脚本
- `策划案可粘贴文案.md`：可直接放进 Word 策划案的活动说明

## 部署准备

你需要：

- 一个 Supabase 项目，用来存储照片和实时同步数据
- 一个静态网站部署平台，例如 Vercel、Netlify、GitHub Pages
- 一台签到处电脑或大屏设备，打开 `screen.html`
- 毕业生手机扫码打开 `index.html`

## 第一步：配置 Supabase

1. 打开 Supabase 项目后台。
2. 进入 SQL Editor。
3. 新建 SQL Query。
4. 粘贴 `supabase_setup.sql` 全部内容。
5. 点击 Run。

这个脚本会创建：

- `graduation_photos` 数据表
- `graduation-photos` 公开图片桶
- 匿名上传和读取策略
- Realtime 监听配置

## 第二步：修改 config.js

打开 `config.js`，修改以下内容：

```js
SUPABASE_URL: "https://你的项目ID.supabase.co",
SUPABASE_ANON_KEY: "你的 anon public key",
UPLOAD_URL: "https://你的部署域名/index.html",
```

Supabase 的 URL 和 anon public key 可以在：

Project Settings -> API

找到。

## 第三步：部署网站

把整个文件夹上传到 Vercel / Netlify / GitHub Pages。

部署完成后，你会得到一个公网地址，例如：

```text
https://summer-graduation-wall.vercel.app
```

然后把 `config.js` 中的 `UPLOAD_URL` 改成：

```text
https://summer-graduation-wall.vercel.app/index.html
```

重新部署一次。

## 第四步：现场使用

1. 签到处电脑打开：

```text
https://你的部署域名/screen.html
```

2. 投屏或连接大屏。
3. 毕业生扫描 screen 页面右侧二维码。
4. 上传毕业照。
5. 大屏自动展示 3 秒，然后加入 3D 照片星球。

## 现场建议

### 设备

- 笔记本电脑 1 台
- 投影 / 大屏 / 电视 1 台
- 稳定网络，优先使用校园 Wi-Fi 或手机热点备选
- 现场工作人员 1 名负责盯屏幕

### 链接传播

本版本没有后台审核，属于“即传即上墙”。

为了避免无关图片出现，建议：

- 只在现场展示二维码，不提前公开链接
- 只在活动群内发送上传链接
- 大屏端保留“暂停接收”按钮，如出现异常可先暂停
- 主持人口播提醒：请上传本人或已授权照片

### 照片数量

3D 照片星球默认展示 52 张照片。

如需修改，打开 `config.js`：

```js
MAX_GLOBE_PHOTOS: 52
```

建议保持 36-72 之间。太少不够热闹，太多会影响低性能电脑流畅度。

## 注意事项

1. 公开图片桶意味着上传后的图片可以通过链接访问。
2. 正式活动前请先用 3-5 台手机测试上传速度。
3. 建议每张图片自动压缩后上传，本包已经在前端做了压缩处理。
4. 若现场网络差，照片可能延迟几秒出现，大屏端也设置了定时补拉机制。
5. 活动结束后，如需清空测试照片，可在 Supabase 中删除表数据和 Storage 文件。
