# Backup-Folders.ps1

$sourcePaths = Get-Content ".\config.txt"
$backupRoot = "D:\Backups"
$date = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$backupDir = Join-Path $backupRoot "Backup_$date"

# Create backup directory
New-Item -Path $backupDir -ItemType Directory -Force | Out-Null

foreach ($path in $sourcePaths) {
    if (Test-Path $path) {
        $folderName = Split-Path $path -Leaf
        $dest = Join-Path $backupDir $folderName
        Copy-Item $path -Destination $dest -Recurse -Force
        Write-Host "✔ Backed up: $path"
    } else {
        Write-Host "❌ Path not found: $path"
    }
}

Write-Host "✅ Backup complete. Files saved in $backupDir"
