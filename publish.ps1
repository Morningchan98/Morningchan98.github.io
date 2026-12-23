# 一键发布到 GitHub Pages
# 用法：.\publish.ps1                       （默认推送到 Morningchan98.github.io）
#       .\publish.ps1 -GitHubUser 其他用户名
param(
    [string]$GitHubUser = "Morningchan98"
)

$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

if (-not (Test-Path ".git")) {
    throw "当前目录不是 git 仓库，请确认脚本位于网站根目录（F:\My_web）。"
}

$repo = "$GitHubUser.github.io"
$url = "https://github.com/$GitHubUser/$repo.git"

# 1. 配置远程仓库地址
$remotes = @(git remote 2>$null)
if ($remotes -contains "origin") {
    git remote set-url origin $url
} else {
    git remote add origin $url
}

# 2. 提交本地改动（如有）
git add -A
if (git status --porcelain) {
    git commit -m "Update site content" | Out-Null
}

# 3. 推送 main 分支
git branch -M main
Write-Host "即将推送到: $url"
git push -u origin main
if ($LASTEXITCODE -ne 0) {
    throw "推送失败：请确认 GitHub 上已创建 Public 仓库 $repo，并在弹出的窗口中完成登录授权。"
}

Write-Host ""
Write-Host "推送完成！" -ForegroundColor Green
Write-Host "请确认仓库 Settings -> Pages：Source = Deploy from a branch，Branch = main / (root)"
Write-Host "稍等 1-3 分钟后访问: https://$GitHubUser.github.io"