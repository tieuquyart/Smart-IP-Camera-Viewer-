# Hướng Dẫn Build APK cho Smart IP Camera Viewer

## ✅ Đã Hoàn Thành

1. ✅ **Login Screen** - Màn hình đăng nhập với UI/UX đẹp
   - Username: `admin`
   - Password: `password`
   - Animation fade-in và slide-up
   - Form validation
   - Error handling

2. ✅ **Authentication Service** - Quản lý đăng nhập/đăng xuất
   - Tích hợp Provider state management
   - Logout button trong menu HomeScreen
   - Auto-redirect khi chưa đăng nhập

## 📋 Cần Làm: Cài Đặt Android SDK

Để build APK, bạn cần cài đặt Android SDK. Có 2 cách:

### Cách 1: Cài Đặt Android Studio (Khuyến Nghị)

1. **Download Android Studio:**
   ```
   https://developer.android.com/studio
   ```

2. **Cài đặt Android Studio:**
   - Chạy file installer đã tải
   - Chọn "Standard Installation"
   - Cài đặt Android SDK, Android SDK Platform, Android Virtual Device

3. **Chấp nhận Android licenses:**
   ```powershell
   C:\src\flutter\bin\flutter.bat doctor --android-licenses
   ```
   Nhấn 'y' để chấp nhận tất cả licenses

4. **Kiểm tra:**
   ```powershell
   C:\src\flutter\bin\flutter.bat doctor -v
   ```

### Cách 2: Cài Đặt Command Line Tools (Nhanh hơn)

1. **Download Android Command Line Tools:**
   ```
   https://developer.android.com/studio#command-tools
   ```
   Chọn "commandlinetools-win-XXXX_latest.zip"

2. **Giải nén và setup:**
   ```powershell
   # Tạo thư mục
   mkdir C:\Android\cmdline-tools
   
   # Giải nén vào C:\Android\cmdline-tools\latest\
   # (Đảm bảo có thư mục bin trong latest/)
   ```

3. **Set environment variables:**
   ```powershell
   # Mở PowerShell as Administrator
   [Environment]::SetEnvironmentVariable("ANDROID_HOME", "C:\Android", "User")
   [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\Android\cmdline-tools\latest\bin;C:\Android\platform-tools", "User")
   ```

4. **Cài đặt SDK packages:**
   ```powershell
   # Khởi động lại PowerShell
   sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```

5. **Chấp nhận licenses:**
   ```powershell
   C:\src\flutter\bin\flutter.bat doctor --android-licenses
   ```

## 🔨 Build APK

Sau khi cài đặt Android SDK:

### Build Release APK:
```powershell
cd c:\workspace\mobile
C:\src\flutter\bin\flutter.bat build apk --release
```

File APK sẽ được tạo tại:
```
c:\workspace\mobile\build\app\outputs\flutter-apk\app-release.apk
```

### Build Debug APK (nhanh hơn, dùng để test):
```powershell
C:\src\flutter\bin\flutter.bat build apk --debug
```

### Build App Bundle (để publish lên Google Play):
```powershell
C:\src\flutter\bin\flutter.bat build appbundle --release
```

## 📱 Cài APK Lên Thiết Bị

### Qua USB:
1. Bật USB Debugging trên điện thoại (Settings > Developer Options)
2. Kết nối điện thoại vào máy tính
3. Cài đặt:
   ```powershell
   C:\src\flutter\bin\flutter.bat install
   ```

### Qua File:
1. Copy file `app-release.apk` vào điện thoại
2. Mở file APK trên điện thoại
3. Cho phép cài đặt từ nguồn unknown (nếu cần)
4. Nhấn Install

## 🎨 Tính Năng Login

### Thông Tin Đăng Nhập:
- **Username:** `admin`
- **Password:** `password`

### UI/UX Features:
- ✨ Gradient background (primary → secondary color)
- 🎭 Fade-in và slide-up animations
- 📝 Form validation (required fields)
- 👁️ Password visibility toggle
- ⚠️ Error message display
- ⏳ Loading indicator
- 📱 Responsive design
- 🎨 Material 3 design

### Security Notes:
⚠️ **Lưu ý:** Đây là demo credentials hardcoded trong code. Trong production:
- Sử dụng API backend để authenticate
- Hash passwords
- Sử dụng JWT tokens
- Implement secure storage cho tokens
- Add biometric authentication (fingerprint/face)

## 🔧 Troubleshooting

### Lỗi "No Android SDK found":
- Cài đặt Android SDK theo hướng dẫn trên
- Set ANDROID_HOME environment variable
- Restart PowerShell/VS Code

### Lỗi "Android license status unknown":
```powershell
C:\src\flutter\bin\flutter.bat doctor --android-licenses
```

### Lỗi Gradle build:
- Đảm bảo có internet connection
- Xóa build cache:
  ```powershell
  C:\src\flutter\bin\flutter.bat clean
  C:\src\flutter\bin\flutter.bat build apk --release
  ```

### Build quá lâu:
- Lần đầu build sẽ download nhiều dependencies (~500MB-1GB)
- Các lần build sau sẽ nhanh hơn nhiều
- Sử dụng `--debug` thay vì `--release` để build nhanh hơn khi test

## 📊 Kích Thước APK Dự Kiến

- **Debug APK:** ~80-100 MB (có debug symbols)
- **Release APK:** ~40-60 MB (optimized)
- **Split APKs:** ~20-30 MB per ABI (arm64-v8a, armeabi-v7a, x86_64)

### Build Split APKs (giảm kích thước):
```powershell
C:\src\flutter\bin\flutter.bat build apk --release --split-per-abi
```

Sẽ tạo 3 APK files:
- `app-armeabi-v7a-release.apk` - Cho điện thoại 32-bit cũ
- `app-arm64-v8a-release.apk` - Cho điện thoại 64-bit hiện đại (phổ biến nhất)
- `app-x86_64-release.apk` - Cho emulator/tablet Intel

## 🎯 Next Steps

Sau khi build APK thành công:

1. **Test trên thiết bị thật:**
   - Cài APK lên điện thoại
   - Test login với admin/password
   - Thêm camera RTSP/HLS
   - Test streaming video
   - Test multi-view

2. **Tối ưu performance:**
   - Profile app với Flutter DevTools
   - Optimize video buffer settings
   - Add memory management

3. **Thêm features:**
   - Push notifications
   - Motion detection alerts
   - Cloud recording
   - Share snapshots

4. **Publish:**
   - Tạo signing key
   - Build signed APK/AAB
   - Upload lên Google Play Store
   - Hoặc distribute trực tiếp APK

## 📞 Support

Nếu gặp vấn đề:
1. Check `flutter doctor -v` output
2. Check Android Studio SDK Manager
3. Restart VS Code và terminal
4. Clean build: `flutter clean && flutter build apk`
