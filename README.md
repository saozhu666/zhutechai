# zhutechai.com · 折镜的个人技术博客

AI · VPS · 科技实测笔记。写给零基础读者的步骤型教程。

| 项目 | 选择 |
| --- | --- |
| 定位 | 可检索的个人知识库；VPS 50% / AI 30% / 资讯 20% |
| 读者 | 零基础小白；正文以步骤为主，原理用 `<details>` 折叠 |
| 作者 | 折镜（单人署名）；AI 辅助整理起草，实测结论人工核验 |
| 技术栈 | Hugo Extended 0.173.1 + PaperMod（main 快照 2ede2cd，要求 Hugo ≥ 0.158），Markdown 存在 Git |
| 托管 | Cloudflare Pages（自动构建） + Cloudflare Web Analytics |
| 订阅 | 第一版只提供 RSS（全文输出）；邮件订阅暂不启用 |
| 视觉 | 跟随系统亮/暗双主题，橙色点缀，克制的技术杂志感 |
| 许可 | 文章 CC BY-NC-SA 4.0，代码 MIT |

## 预览

| 首页（亮） | 首页（暗） |
| --- | --- |
| ![首页亮色](docs/screenshots/home-light.png) | ![首页暗色](docs/screenshots/home-dark.png) |

| 文章页（亮） | 文章页（暗） |
| --- | --- |
| ![文章亮色](docs/screenshots/post-light.png) | ![文章暗色](docs/screenshots/post-dark.png) |

> 截图来自本地 `public/` 正式构建（Hugo 0.173.1 + PaperMod main 快照 2ede2cd，Chromium 无头渲染）。

## 目录结构

```
.
├── content/                 # 文章与独立页（进 Git）
│   ├── vps/                 # VPS 栏目：/vps/xxx/
│   ├── ai/                  # AI 栏目：/ai/xxx/
│   ├── news/                # 资讯栏目：/news/xxx/
│   ├── about/               # 关于页
│   ├── archives/            # 归档页
│   └── search/              # 搜索页
├── drafts/                  # 草稿箱（.gitignore 排除，只留本地）
├── layouts/                 # 对主题的少量覆盖（首页、文章页、归档、RSS、短代码）
├── assets/css/extended/     # 折镜自定义样式（编号即加载顺序）
├── static/                  # 图标、OG 封面、搜索增强脚本
├── scripts/                 # 写作与构建脚本
├── themes/PaperMod/         # 主题源码（v8.0 之后 main 快照 2ede2cd，已随仓库提交，无需 submodule）
├── i18n/zh.yaml             # 界面中文文案
├── hugo.yaml                # 站点配置
└── .github/workflows/       # Cloudflare Pages 自动部署
```

## 日常写作：三条命令

在仓库根目录（Git Bash / WSL / macOS / Linux 均可）：

```bash
# 1. 新建文章（默认 draft: true）
bash scripts/new.sh vps how-to-install-nginx "Ubuntu 24.04 安装 Nginx 手把手"

# 2. 本地预览（自动合并 drafts/ 草稿），打开 http://127.0.0.1:1313/
bash scripts/preview.sh

# 3. 写完后：把 draft: true 改成 false，提交并推送
git add -A && git commit -m "post: 新文章标题" && git push
```

- 写了一半想先放着：把文件移到 `drafts/` 即可，不会被提交。
- 只想要“正式构建”的效果：`bash scripts/build.sh` 后 `bash scripts/preview-build.sh`。
- 清理临时产物：`bash scripts/clean.sh`。

## 写文章时能用的东西

- **提示框**：`{{< callout tip >}}…{{< /callout >}}`，类型有 `tip` / `warn` / `info`。
- **原理折叠**：直接写 `<details><summary>点开看：为什么…</summary>…</details>`（`hugo.yaml` 已开启 `unsafe` 以支持）。
- **封面**：图片放 `static/images/`，front matter 写 `cover: { image: "/images/xxx.png", alt: "…" }`。
- **标签**：`tags: ["VPS", "SSH"]`，自动生成 `/tags/xxx/` 交叉索引。
- **隐藏某篇不上首页/归档**：front matter 加 `hiddenInHomeList: true`。

## 上线到 Cloudflare Pages（首次配置）

1. 在 Cloudflare 注册并把 `zhutechai.com` 的 DNS 迁到 Cloudflare。
2. 在 GitHub 新建公开仓库 `saozhu666/zhutechai`，推送本仓库。
3. Cloudflare 控制台 → Workers & Pages → 创建 Pages 项目，项目名 **zhutechai**，构建方式选 **Direct Upload**（构建交给 GitHub Actions）。
4. GitHub 仓库 Settings → Secrets and variables → Actions 添加：
   - `CLOUDFLARE_API_TOKEN`：Cloudflare API Token，权限 *Cloudflare Pages: Edit*
   - `CLOUDFLARE_ACCOUNT_ID`：Cloudflare 账户 ID
5. 推送 main 分支即自动构建并发布；到 Cloudflare Pages → zhutechai → Custom domains 绑定 `zhutechai.com`（以及 `www` 重定向）。
6. Cloudflare 控制台 → Web Analytics 添加站点，拿到 token 填进 `hugo.yaml` 的 `params.analytics.cloudflare.token`。
7. （暂不做）邮件订阅：第一版只用 RSS 订阅，不接第三方邮件服务。以后想加 Buttondown 等时，把订阅页地址填进 `hugo.yaml` 的 `params.newsletterURL`，首页横幅会自动出现“邮件订阅”按钮；留空则不显示（当前留空）。

## 备份到 Google Drive

备份由站长手动放到 Google Drive（保留最近 12 份），仓库里不再附带自动备份脚本。

**备份什么**：整个博客工作区，重点是 `drafts/` 里的草稿（不在 GitHub）和站点配置；`public/`、`resources/`、`hugo.exe` 是构建产物或本地工具，可以不备。

**怎么备**：把 `C:\Users\zhu\Desktop\个人博客网站` 整个文件夹（或至少 `content/`、`drafts/`、`hugo.yaml`、`layouts/`、`assets/`、`static/`、`scripts/`）复制到 Google Drive 里带日期的文件夹，例如 `zhutechai-backup-2026-12-27`；定期清理旧份，保留最近 12 份。

> 恢复：把备份文件夹拷回本机任意路径，装好 Hugo 后 `bash scripts/preview.sh` 即可预览，`git push` 即可重新部署。

## 本地工具

- 仓库根目录的 `hugo.exe`（v0.173.1 Extended，Windows amd64）已被 `.gitignore` 排除，只供本机使用；CI 用 `peaceiris/actions-hugo` 安装同版本。
- 非 Windows 系统：把 Hugo Extended ≥ 0.158 装进 PATH 即可，脚本会自动找到。

## 说明

- 首批 4 篇文章（2 篇 VPS、1 篇 AI、1 篇资讯月报）是**示例内容**，用来把栏目、排版和流程跑通；上线前请替换成你自己的实测内容，尤其是资讯月报里的趋势判断。
- 页脚保留 “Powered by Hugo & PaperMod” 署名，主题为 MIT 许可。

<!-- 状态：2026-12-27 博客已上线；GitHub Actions 自动部署验证通过；备份为手动放 Google Drive -->
