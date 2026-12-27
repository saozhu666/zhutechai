# 交付说明 · zhutechai.com

> 给「折镜」的建站交接清单：哪些已经做好、哪些需要你亲手点几下、哪些是占位要替换。

## 一、已完成（本地可直接跑）

| 项目 | 状态 | 说明 |
| --- | --- | --- |
| Hugo 站点 | ✅ 已构建 | Hugo Extended 0.173.1（仓库根 `hugo.exe`），`bash scripts/build.sh` 输出到 `public/` |
| 主题 | ✅ 已接入 | PaperMod（main 快照 2ede2cd），本地 `themes/PaperMod`，不依赖网络拉取 |
| 首页 | ✅ 已定制 | 折镜署名横幅 + 三栏入口卡片 + 最新文章列表；按钮：从 VPS 开始 / 邮件订阅 / 关于折镜 |
| 栏目与 URL | ✅ 已建 | `/vps/` `/ai/` `/news/`，文章路径 `/vps/文章名/`；标签 `/tags/标签/` |
| 视觉 | ✅ 已定制 | 亮/暗跟随系统 + 手动切换（localStorage 记忆）；橙色 `#e8582a`（暗色 `#ff7a4d`）点缀；技术杂志排版 |
| 文章页 | ✅ 已定制 | 栏目徽章、面包屑、折叠目录、提示框、`<details>` 原理折叠、代码复制、阅读进度条、上下篇 |
| 搜索 | ✅ 已启用 | 主题静态搜索（Fuse.js），索引 `public/index.json` 仅含三个栏目文章；空态/无结果中文提示 |
| 归档 / 标签 / 404 | ✅ 已定制 | 归档月份显示中文；标签胶囊样式 |
| RSS | ✅ 已定制 | 全文输出，只含三个栏目文章；每栏目也有独立 feed（`/vps/index.xml` 等） |
| 关于页 | ✅ 已写 | 折镜署名、三栏介绍、写作原则、更新节奏、许可、GitHub 勘误入口 |
| 示例文章 | ✅ 4 篇 | VPS 2 篇（选购清单、初始化清单）、AI 1 篇（四段式提示词模板）、资讯 1 篇（12 月月报示例） |
| 草稿隔离 | ✅ 已做 | `drafts/` 不进 Git；`bash scripts/preview.sh` 本地预览时临时合并 |
| 脚本 | ✅ 已测 | `new.sh` / `preview.sh` / `build.sh` / `preview-build.sh` / `clean.sh` / `vps-backup.sh` |
| 自动部署 | ✅ 已写 | `.github/workflows/deploy.yml`：push main → Hugo 构建 → wrangler 发布到 Cloudflare Pages 项目 `zhutechai` |
| 品牌资源 | ✅ 已生成 | favicon（ico/16/32/apple-touch/svg）、OG 封面 `static/images/og-cover.png`（1200×630） |
| 许可 | ✅ 已写 | `LICENSE`：代码 MIT，文章 CC BY-NC-SA 4.0（页脚同步展示） |

## 二、上线前需要你亲手做的（我无法替你操作账号）

1. **Cloudflare**：注册/登录 → 把 `zhutechai.com` 的 DNS 迁到 Cloudflare（改 NS 记录）。
2. **GitHub**：新建公开仓库 `saozhu666/zhutechai`，把本目录推送上去（本目录目前还没 `git init`，见下）。
3. **Cloudflare Pages**：控制台 → Workers & Pages → 创建 → Pages → **Direct Upload**，项目名 `zhutechai`。
4. **GitHub Secrets**：仓库 Settings → Secrets and variables → Actions 添加 `CLOUDFLARE_API_TOKEN`（权限 Cloudflare Pages: Edit）和 `CLOUDFLARE_ACCOUNT_ID`。
5. **绑定域名**：Cloudflare Pages → zhutechai → Custom domains → 添加 `zhutechai.com`（建议同时加 `www` 并 301 到裸域）。
6. **Cloudflare Web Analytics**：控制台 → Web Analytics → 添加站点 → 复制 token → 填到 `hugo.yaml` 的 `params.analytics.cloudflare.token`（现在是空字符串，填了才会注入统计脚本）。
7. **Buttondown**：注册 → 创建 newsletter（建议用户名 `zhutechai`）→ 确认订阅页地址，填到 `hugo.yaml` 的 `params.newsletterURL`（目前是占位 `https://buttondown.email/zhutechai`，如果被占用请换成你的真实地址）。
8. **VPS 备份**：`cp .env.backup.example .env.backup` 填主机/用户/路径 → 手动跑一次 `bash scripts/vps-backup.sh` → 在 Windows 任务计划程序里每周跑一次 `bash scripts/vps-backup.sh --cron`。

## 三、占位与示例，需要你替换

- **4 篇示例文章**：都是按你的定位写的示范稿，上线前请替换/改写为你的实测内容，尤其是月报里的趋势判断（文中已注明是示例）。
- **Buttondown 地址**：`hugo.yaml` → `params.newsletterURL`。
- **Cloudflare Analytics token**：`hugo.yaml` → `params.analytics.cloudflare.token`（留空则不统计）。
- **关于页**：`content/about/index.md` 里的自我介绍目前是通用文案，可按你的口吻调整。
- **GitHub 勘误入口**：目前指向 `https://github.com/saozhu666`（你的账号主页），仓库建好后可改为具体 issues 地址。

## 四、已验证项

- `bash scripts/build.sh`：0 ERROR / 0 WARN，43 页，`public/` 约 0.7 MB。
- 全部内部链接（href/src）检查：0 缺失。
- sitemap 23 条 URL 全部为 `https://zhutechai.com/…`；`public/` 中 0 处 localhost 残留。
- 草稿 `drafts/example-draft.md` 不在 `public/` 中；`preview.sh` 预览时可见。
- 搜索实测：输入「VPS」出 4 条，输入「月报」出 1 条，输入不存在的词显示无结果提示。
- 主题切换：`data-theme` 在 dark/light 间切换并写入 localStorage。
- 折叠块、提示框、代码复制按钮、阅读进度条、RSS 全文输出：均实测生效。
- 截图：`docs/screenshots/`（首页亮/暗、文章页亮/暗、移动端首页）。

## 五、后置项（按已确认方案暂不做）

- 评论系统（Giscus 等）——MVP 明确不做。
- 邮件订阅真正接入（只放了按钮链接，表单在 Buttondown 页面）。
- 会员/付费/广告——前 6 个月不变现。
- 多语言——仅简体中文。
- 旧文章改写——你手里 1–2 篇旧文需要你自己提供或改写，我没有读取你电脑上的其他文件。
