$rootDir = "C:\Users\User\Desktop\ABAP"
Set-Location -Path $rootDir

Get-ChildItem -Path $rootDir -Directory | ForEach-Object {
    $subGit = Join-Path -Path $_.FullName -ChildPath ".git"
    if (Test-Path -Path $subGit) {
        Remove-Item -Path $subGit -Recurse -Force
    }
    $files = Get-ChildItem -Path $_.FullName -Recurse -File -Force
    if (-not $files) {
        New-Item -ItemType File -Path (Join-Path -Path $_.FullName -ChildPath ".gitkeep") -Force | Out-Null
    }
}

git add -A
$status = git status --porcelain
if ($status) {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    git commit -m "Update ABAP folders ($timestamp)"
}

git pull origin main --no-rebase --no-edit
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n[成功] 所有資料夾與程式檔案已同步上傳至 GitHub！" -ForegroundColor Green
} else {
    Write-Host "`n[失敗] 推送過程發生錯誤，請檢查上方紅色訊息。" -ForegroundColor Red
}

Read-Host "`n按 Enter 鍵關閉視窗"