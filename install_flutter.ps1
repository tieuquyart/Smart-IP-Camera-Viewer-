# Script cài đặt Flutter trên Windows
# Chạy script này với PowerShell

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Flutter Installation Script for Windows" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Đường dẫn cài đặt Flutter
$flutterPath = "C:\src\flutter"
$flutterBin = "$flutterPath\bin"

# Kiểm tra Flutter đã tồn tại chưa
if (Test-Path $flutterBin) {
    Write-Host "Flutter đã được cài đặt tại $flutterPath" -ForegroundColor Green
    Write-Host "Đang cập nhật Flutter..." -ForegroundColor Yellow
    Set-Location $flutterPath
    git pull
} else {
    Write-Host "Đang tải Flutter SDK..." -ForegroundColor Yellow
    
    # Tạo thư mục C:\src nếu chưa có
    if (!(Test-Path "C:\src")) {
        New-Item -ItemType Directory -Path "C:\src" | Out-Null
    }
    
    # Clone Flutter repository
    Write-Host "Clone Flutter từ GitHub..." -ForegroundColor Yellow
    Set-Location "C:\src"
    git clone https://github.com/flutter/flutter.git -b stable
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Lỗi khi clone Flutter!" -ForegroundColor Red
        exit 1
    }
}

# Thêm Flutter vào PATH
Write-Host ""
Write-Host "Đang cấu hình PATH..." -ForegroundColor Yellow

$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($currentPath -notlike "*$flutterBin*") {
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$currentPath;$flutterBin",
        "User"
    )
    Write-Host "Đã thêm Flutter vào PATH" -ForegroundColor Green
} else {
    Write-Host "Flutter đã có trong PATH" -ForegroundColor Green
}

# Refresh PATH trong session hiện tại
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "User") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "Machine")

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Chạy Flutter Doctor..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Chạy flutter doctor
Set-Location $flutterPath
& "$flutterBin\flutter.bat" doctor

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Cài đặt hoàn tất!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Lưu ý:" -ForegroundColor Yellow
Write-Host "1. Đóng và mở lại PowerShell để PATH có hiệu lực" -ForegroundColor White
Write-Host "2. Chạy 'flutter doctor' để kiểm tra cài đặt" -ForegroundColor White
Write-Host "3. Cài đặt Android Studio để phát triển Android" -ForegroundColor White
Write-Host ""
Write-Host "Tiếp theo:" -ForegroundColor Cyan
Write-Host "cd c:\workspace\mobile" -ForegroundColor White
Write-Host "flutter pub get" -ForegroundColor White
Write-Host "flutter run" -ForegroundColor White
