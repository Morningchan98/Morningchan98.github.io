# 倪明成 · 个人主页（GitHub Pages）

纯静态单页网站，零依赖、零构建：`index.html` 自包含全部样式与脚本，`assets/favicon.svg` 为站点图标。

- 仓库：`Morningchan98/Morningchan98.github.io`（Public，`main` 分支）
- 网址：`https://morningchan98.github.io`

## 一、如何更新线上内容

本机已配置好免令牌推送：SSH 使用新生成的 ed25519 密钥（`~/.ssh/id_ed25519`，已加入 GitHub），并已写入 `~/.ssh/config` 走 `ssh.github.com:443`；本仓库 `origin` 指向 `git@github.com:Morningchan98/Morningchan98.github.io.git`，本地 `main` 已与远端对齐并跟踪 `origin/main`。

### 改完内容后推送（在 `F:\My_web` 中）

```powershell
git add -A
git commit -m "Update content"
git push
```

也可以直接把改动交给豆包助手同步（助手通过 SSH 推送，1 分钟左右 Pages 自动重建生效）。

`.\publish.ps1` 仍可用：它会设置好 SSH 远端并推送（可加 `-GitHubUser 其他用户名` 推到别的账号）。

> 备用方案：若 SSH 不可用，`api.github.com` 可通时也可用 GitHub API 的 Contents 接口更新文件（需要临时令牌）。

## 二、Pages 设置

已通过 API 开启：Source = `Deploy from a branch`，Branch = `main` / `/ (root)`。可在仓库 Settings → Pages 中查看或修改。

## 二、日常修改

- **文字内容**：全部在 `index.html` 里，搜索对应文案直接修改。
- **中英文切换**：右上角有 `EN / 中文` 按钮（在主题按钮左侧），选择结果记在浏览器 `localStorage['mn-lang']`；也可用网址参数直接指定语言：`?lang=en`（英文）、`?lang=zh`（中文）。默认中文。
- **英文文案**：在 `index.html` 底部脚本里：
  - `I18N_EN_HTML`：带 `data-i18n="key"` 的富文本块（首屏介绍、关于我三段、成果说明等）；
  - `EN_TEXT`：普通文字，按**中文原文**一对一匹配英文（改了中文原文要同步改这里的 key）；
  - `EN_ATTR`：`aria-label` 无障碍标签；
  - 论文条目可选 `titleEn` / `journalEn` 字段：有则英文版显示英文，否则沿用原字段（当前中文期刊《天然气勘探与开发》那条已加）。
- **论文列表**：已按 ResearchGate / OpenAlex 公开记录填入 `index.html` 底部 `DATA.publications`（11 条，含标题、作者、期刊、年份、DOI、第一作者 / 会议论文标记），页面自动渲染；要增删条目直接改这个数组即可。
- **研究主页链接**：`关于我` 信息卡与 `联系` 区已链接到 ResearchGate 主页（`https://www.researchgate.net/profile/Mingcheng-Ni-2`）。
- **统计数字**：搜索 `data-count`（首页数据条）与 `mini-stats`（专利 / 软著）修改。
- **项目与荣誉**：搜索 `proj-list`、`honor-list` 区块修改。
- **配色与字体**：`<style>` 顶部的 `:root`（浅色）与 `[data-theme="dark"]`（深色）两组变量。
- **GitHub / ORCID / Google Scholar 链接**：可在首屏按钮区与联系区自行添加 `<a class="btn ..." href="...">`。

## 三、发布前请核对

- 邮箱（当前为 `853719342@qq.com`）、论文数量（12 篇，一作 6 篇）、专利（9 项，授权 4 项）、软著（1 项）、项目名称与“第 2 完成人”等表述，请按最新申报口径确认后再公开。
- 论文列表来自公开学术数据库可检索到的 11 条记录（4 条第一作者、2 条会议论文、1 条中文期刊）；如还有未收录的第一作者论文（如 Petroleum Science、中文核心等），把题名发来即可补齐到 12 篇。
- 页面提供了深 / 浅色两套主题，右上角按钮切换，默认跟随系统设置。

## 四、目录结构

```
F:\My_web
├── index.html        # 站点全部内容（HTML + CSS + JS）
├── assets/
│   └── favicon.svg   # 站点图标（CO₂ 分子）
├── publish.ps1       # 一键推送到 GitHub Pages 的脚本
├── .nojekyll         # 跳过 Jekyll 构建
└── README.md
```