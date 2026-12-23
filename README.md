# 倪明成 · 个人主页（GitHub Pages）

纯静态单页网站，零依赖、零构建：`index.html` 自包含全部样式与脚本，`assets/favicon.svg` 为站点图标。

- 仓库：`Morningchan98/Morningchan98.github.io`（Public，`main` 分支）
- 网址：`https://morningchan98.github.io`

## 一、如何更新线上内容

### 方式 A：用 API 同步（推荐，本机 github.com:443 不通时也能用）

让豆包助手把 `F:\My_web` 的改动同步到 GitHub 即可（走 `api.github.com`）。

### 方式 B：用 git 推送（需要能访问 github.com 或已配置代理）

```powershell
.\publish.ps1                       # 默认推到 Morningchan98/Morningchan98.github.io
.\publish.ps1 -GitHubUser 其他用户名  # 推到别的账号
```

首次推送会弹出浏览器登录 GitHub 授权；若系统禁止运行本地脚本，可改用：

```powershell
powershell -ExecutionPolicy Bypass -File .\publish.ps1
```

> 提示：线上是通过 API 首次发布的，若要让本地 git 与线上历史对齐，建议先 `git clone` 一份远端再在其上修改推送（或直接复制本地新文件覆盖）。

## 二、Pages 设置

已通过 API 开启：Source = `Deploy from a branch`，Branch = `main` / `/ (root)`。可在仓库 Settings → Pages 中查看或修改。

## 二、日常修改

- **文字内容**：全部在 `index.html` 里，搜索对应文案直接修改。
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