# 光储医保（保险经纪人） 一键部署脚本
# 用法：在 PowerShell 中执行 .\deploy.ps1 或双击外层的 一键部署网站.bat

$message = Read-Host "请输入本次更新说明（例如：更新了首页图片）"
if ([string]::IsNullOrEmpty($message)) {
    $message = "Weekly update $(Get-Date -Format 'yyyy-MM-dd')"
}

git add .
git commit -m $message
git push

Write-Host ""
Write-Host "✅ 部署完成！Vercel 将在 1-2 分钟内自动更新线上网站。" -ForegroundColor Green
Write-Host "📎 查看部署状态：https://vercel.com" -ForegroundColor Cyan
