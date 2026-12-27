# 交付说明 · zhutechai.com

> 给「折镜」的建站交接清单：哪些已经做好、哪些需要你亲手点几下、哪些是占位要替换。

## 一、已完成（本地可直接跑）

| 项目 | 状态 | 说明 |
| --- | --- | --- |
| Hugo 站点 | ✅ 已构建 | Hugo Extended 0.173.1（仓库根 `hugo.exe`），`bash scripts/build.sh` 输出到 `public/` |
| 主题 | ✅ 已接入 | PaperMod（main 快照 2ede2cd），本地 `themes/PaperMod`，不依赖网络拉取 |
| 首页 | ✅ 已定制 | 折镜署名横幅 + 三栏入口卡片 + 最新文章列表；按钮：从 VPS 开始 / 关于折镜（邮件订阅暂不启用） |
| 栏目与 URL | ✅ 已建 | `/vps/` `/ai/` `/news/`，文章路径 `/vps/文章名/`；标签 `/tags/标签/` |
| 视觉 | ✅ 已定制 | 亮/暗跟随系统 + 手动切换（localStorage 记忆）；橙色 `#e8582a`（暗色 `#ff7a4d`）点缀；技术杂志排版 |
| 文章页 | ✅ 已定制 | 栏目徽章、面包屑、折叠目录、提示框、`<details>` 原理折叠、代码复制、阅读进度条、上下篇 |
| 搜索 | ✅ 已启用 | 主题静态搜索（Fuse.js），索引 `public/index.json` 仅含三个栏目文章；空态/无结果中文提示 |
| 归档 / 标签 / 404 | ✅ 已定制 | 归档月份显示中文；标签胶囊样式 |
| RSS | ✅ 已定制 | 全文输出，只含三个栏目文章；每栏目也有独立 feed（`/vps/index.xml` 等） |
| 关于页 | ✅ 已写 | 折镜署名、三栏介绍、写作原则、更新节奏、许可、GitHub 勘误入口 |
| 示例文章 | ✅ 4 篇 | VPS 2 篇（选购清单、初始化清单）、AI 1 篇（四段式提示词模板）、资讯 1 篇（12 月月报示例） |
| 草稿隔离 | ✅ 已做 | `drafts/` 不进 Git；`bash scripts/preview.sh` 本地预览时临时合并；草稿随工作区手动备份到 Google Drive |
| 脚本 | ✅ 已测 | `new.sh` / `preview.sh` / `build.sh` / `preview-build.sh` / `clean.sh` |
| 自动部署 | ✅ 已写 | `.github/workflows/deploy.yml`：push main → Hugo 构建 → wrangler 发布到 Cloudflare Pages 项目 `zhutechai` |
| 品牌资源 | ✅ 已生成 | favicon（ico/16/32/apple-touch/svg）、OG 封面 `static/images/og-cover.png`（1200×630） |
| 许可 | ✅ 已写 | `LICENSE`：代码 MIT，文章 CC BY-NC-SA 4.0（页脚同步展示） |

## 二、上线状态（2026-12-27 已全部完成）

1. **GitHub**：公开仓库 `saozhu666/zhutechai` 已建好并推送全量（workflow、图片、主题都在），默认分支 `main`。
2. **Cloudflare Pages**：项目 `zhutechai` 已创建，`zhutechai.com` 与 `www.zhutechai.com` 均已绑定上线。
3. **自动部署**：GitHub Secrets 已配 `CLOUDFLARE_API_TOKEN` / `CLOUDFLARE_ACCOUNT_ID`；push main 自动构建并部署已验证通过（最新一次运行 success）。
4. **统计**：Web Analytics token 已填入 `hugo.yaml` 的 `params.analytics.cloudflare.token`，线上每页均已注入 beacon，统计生效。
5. **邮件订阅**：暂不启用，第一版只用 RSS。`params.newsletterURL` 保持留空，首页不显示“邮件订阅”按钮；以后 Buttondown 弄好后把订阅页地址填回去即可。
6. **备份**：不做 VPS 自动备份，改为站长手动把工作区放到 Google Drive，保留最近 12 份。仓库不再附带自动备份脚本。

## 三、占位与示例，需要你替换

- **4 篇示例文章**：都是按你的定位写的示范稿，上线前请替换/改写为你的实测内容，尤其是月报里的趋势判断（文中已注明是示例）。
- **关于页**：`content/about/index.md` 里的自我介绍目前是通用文案，可按你的口吻调整。
- **GitHub 勘误入口**：关于页目前指向 `https://github.com/saozhu666`（账号主页），可改为仓库的 issues 地址 `https://github.com/saozhu666/zhutechai/issues`。

## 四、已验证项

- `bash scripts/build.sh`：0 ERROR / 0 WARN，43 页，`public/` 约 0.7 MB。
- 全部内部链接（href/src）检查：0 缺失。
- sitemap 23 条 URL 全部为 `https://zhutechai.com/…`；`public/` 中 0 处 localhost 残留。
- 草稿 `drafts/example-draft.md` 不在 `public/` 中；`preview.sh` 预览时可见。
- 搜索实测：输入「VPS」出 4 条，输入「月报」出 1 条，输入不存在的词显示无结果提示。
- 主题切换：`data-theme` 在 dark/light 间切换并写入 localStorage。
- 折叠块、提示框、代码复制按钮、阅读进度条、RSS 全文输出：均实测生效；首页已无“邮件订阅”按钮。
- 截图：`docs/screenshots/`（首页亮/暗、文章页亮/暗、移动端首页）。
- 线上实测（`https://zhutechai.com`）：首页、三个栏目、归档、关于、搜索、3 篇文章页均 200；`www` 返回 200 且 canonical 指向裸域；RSS 4 篇、搜索索引 4 篇；Cloudflare beacon 已注入；首页已无“邮件订阅”按钮（最新部署 `f3fed0e`）。
- GitHub Actions：最新运行（`f3fed0e`）Build 与 Deploy 全部 success。

## 五、后置项（按已确认方案暂不做）

- 评论系统（Giscus 等）——MVP 明确不做。
- 邮件订阅：按你的决定暂不启用，第一版只保留 RSS；`hugo.yaml` 的 `newsletterURL` 留空，以后填上地址即可恢复按钮。
- 会员/付费/广告——前 6 个月不变现。
- 多语言——仅简体中文。
- 旧文章改写——你手里 1–2 篇旧文需要你自己提供或改写，我没有读取你电脑上的其他文件。
- 自动备份——已改为手动放 Google Drive，不做定时任务。
