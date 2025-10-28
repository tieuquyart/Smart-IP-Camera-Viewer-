# Cài Đặt Android Studio và Build APK - Hướng Dẫn Chi Tiết

## Bước 1: Download Android Studio

1. **Truy cập trang chính thức:**
   ```
   https://developer.android.com/studio
   ```

2. **Click nút "Download Android Studio"**
   - File khoảng 1-1.5 GB
   - Chọn phiên bản Windows 64-bit

3. **Chấp nhận Terms and Conditions**

## Bước 2: Cài Đặt Android Studio

1. **Chạy file installer** (android-studio-XXXX.exe)

2. **Chọn components để cài:**
   - ✅ Android Studio
   - ✅ Android Virtual Device (nếu muốn dùng emulator)

3. **Chọn thư mục cài đặt:**
   - Mặc định: `C:\Program Files\Android\Android Studio`
   - Hoặc chọn thư mục khác nếu muốn

4. **Chọn Start Menu folder:** (giữ mặc định)

5. **Nhấn Install** và đợi (5-10 phút)

## Bước 3: Setup Android Studio Lần Đầu

1. **Start Android Studio** (sau khi cài xong)

2. **Import Settings:** 
   - Chọn "Do not import settings" (nếu lần đầu)

3. **Android Studio Setup Wizard:**
   
   a) **Welcome Screen:** Nhấn "Next"
   
   b) **Install Type:** 
      - Chọn **"Standard"** (khuyến nghị)
      - Nhấn "Next"
   
   c) **Select UI Theme:**
      - Chọn Light hoặc Dark theme (tùy thích)
      - Nhấn "Next"
   
   d) **Verify Settings:**
      - Kiểm tra sẽ cài:
        - Android SDK
        - Android SDK Platform (Android 14.0)
        - Performance (Intel HAXM hoặc Hyper-V)
        - Android Virtual Device
      - Nhấn "Next"
   
   e) **License Agreement:**
      - Đọc và accept tất cả licenses
      - ✅ Check "Accept" cho từng license
      - Nhấn "Finish"

4. **Downloading Components:**
   - Android SDK (~3-4 GB)
   - Platform tools
   - Build tools
   - Đợi download hoàn tất (10-30 phút tùy internet)

5. **Finish Setup:**
   - Nhấn "Finish" khi hoàn tất

## Bước 4: Cấu Hình Flutter với Android SDK

1. **Mở PowerShell** (không cần Administrator)

2. **Chấp nhận Android licenses:**
   ```powershell
   C:\src\flutter\bin\flutter.bat doctor --android-licenses
   ```
   
   - Sẽ hiện nhiều licenses
   - Nhấn **y** (yes) và **Enter** cho tất cả
   - Lặp lại cho đến khi hết

3. **Kiểm tra Flutter doctor:**
   ```powershell
   C:\src\flutter\bin\flutter.bat doctor -v
   ```
   
   - Nên thấy ✅ cho Android toolchain
   - Nếu vẫn có lỗi, xem phần Troubleshooting bên dưới

## Bước 5: Build APK

### A. Build Release APK (Khuyến nghị - kích thước nhỏ hơn)

```powershell
cd c:\workspace\mobile
C:\src\flutter\bin\flutter.bat build apk --release
```

**Thời gian:** 
- Lần đầu: 5-15 phút (download Gradle dependencies)
- Các lần sau: 1-3 phút

**Output:**
```
✓ Built build\app\outputs\flutter-apk\app-release.apk (XX.X MB)
```

### B. Build Debug APK (Nhanh hơn, dùng để test)

```powershell
C:\src\flutter\bin\flutter.bat build apk --debug
```

### C. Build Split APKs (Giảm kích thước - 1 file cho mỗi CPU)

```powershell
C:\src\flutter\bin\flutter.bat build apk --release --split-per-abi
```

Sẽ tạo 3 files:
- `app-armeabi-v7a-release.apk` - Cho điện thoại 32-bit cũ
- `app-arm64-v8a-release.apk` - Cho điện thoại 64-bit (phổ biến nhất) ⭐
- `app-x86_64-release.apk` - Cho emulator

## Bước 6: Cài APK Lên Điện Thoại

### Cách 1: Qua USB (Khuyến nghị)

1. **Bật USB Debugging trên điện thoại:**
   - Vào **Settings** > **About phone**
   - Nhấn **Build number** 7 lần (để bật Developer mode)
   - Quay lại Settings > **Developer options**
   - Bật **USB debugging**

2. **Kết nối điện thoại vào máy tính qua USB:**
   - Kết nối cáp USB
   - Trên điện thoại: Chọn "File Transfer" hoặc "MTP" mode
   - Chấp nhận "Allow USB debugging" prompt

3. **Kiểm tra kết nối:**
   ```powershell
   C:\src\flutter\bin\flutter.bat devices
   ```
   
   Nên thấy điện thoại của bạn trong danh sách

4. **Cài đặt APK:**
   ```powershell
   C:\src\flutter\bin\flutter.bat install
   ```
   
   Hoặc chỉ định file APK:
   ```powershell
   # Cài release APK
   adb install build\app\outputs\flutter-apk\app-release.apk
   
   # Hoặc arm64 split APK (cho điện thoại hiện đại)
   adb install build\app\outputs\flutter-apk\app-arm64-v8a-release.apk
   ```

### Cách 2: Copy File APK (Không cần USB debugging)

1. **Copy APK vào điện thoại:**
   - Kết nối USB (chọn File Transfer mode)
   - Copy file từ:
     ```
     c:\workspace\mobile\build\app\outputs\flutter-apk\app-release.apk
     ```
   - Paste vào điện thoại (thư mục Download hoặc Documents)

2. **Cài đặt từ điện thoại:**
   - Mở File Manager trên điện thoại
   - Tìm file `app-release.apk`
   - Nhấn vào file
   - Chấp nhận "Install from unknown sources" (nếu hỏi)
   - Nhấn **Install**
   - Đợi cài đặt hoàn tất
   - Nhấn **Open** hoặc tìm app "Smart IP Camera Viewer" trong launcher

### Cách 3: Qua Email/Cloud

1. **Upload APK:**
   - Upload file APK lên Google Drive / Dropbox / OneDrive
   - Hoặc gửi qua Email cho chính mình

2. **Download và cài trên điện thoại:**
   - Mở email/cloud link trên điện thoại
   - Download APK
   - Mở file và cài đặt

## Bước 7: Test App Trên Điện Thoại

1. **Mở app "Smart IP Camera Viewer"**

2. **Đăng nhập:**
   - Username: `admin`
   - Password: `password`

3. **Test các tính năng:**
   - ✅ Login screen animation
   - ✅ Thêm camera (nhấn nút +)
   - ✅ Phát video RTSP/HLS
   - ✅ Multi-view (xem nhiều camera)
   - ✅ Snapshot (chụp ảnh)
   - ✅ Fullscreen
   - ✅ Đăng xuất

4. **Test với camera demo:**
   - Name: **Demo Camera**
   - Type: **RTSP**
   - URL: `rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4`
   - Username: (để trống)
   - Password: (để trống)

## 📊 Thông Tin APK

### Kích Thước Dự Kiến:
- **Release APK:** ~45-65 MB
- **Debug APK:** ~80-100 MB
- **Split APK (arm64):** ~25-35 MB

### Yêu Cầu Hệ Thống:
- **Android:** 5.0 (API 21) trở lên
- **RAM:** Tối thiểu 2GB
- **Quyền cần thiết:**
  - Internet
  - WiFi state
  - Network state
  - Storage (cho snapshot)

## 🔧 Troubleshooting

### Lỗi: "Android toolchain not found"

**Nguyên nhân:** Android SDK chưa được cài đúng

**Giải pháp:**
1. Mở Android Studio
2. **Tools** > **SDK Manager**
3. Trong tab **SDK Platforms**, đảm bảo có ít nhất 1 Android version được check (khuyến nghị Android 14.0)
4. Trong tab **SDK Tools**, đảm bảo có:
   - ✅ Android SDK Build-Tools
   - ✅ Android SDK Command-line Tools
   - ✅ Android SDK Platform-Tools
   - ✅ Android Emulator (optional)
5. Nhấn **Apply** để cài
6. Chạy lại: `flutter doctor --android-licenses`

### Lỗi: "Gradle build failed"

**Giải pháp 1 - Clean build:**
```powershell
cd c:\workspace\mobile
C:\src\flutter\bin\flutter.bat clean
C:\src\flutter\bin\flutter.bat pub get
C:\src\flutter\bin\flutter.bat build apk --release
```

**Giải pháp 2 - Xóa Gradle cache:**
```powershell
# Xóa thư mục .gradle
Remove-Item -Recurse -Force "$env:USERPROFILE\.gradle\caches"
# Build lại
C:\src\flutter\bin\flutter.bat build apk --release
```

**Giải pháp 3 - Kiểm tra internet:**
- Gradle cần download dependencies lần đầu
- Đảm bảo có internet connection ổn định

### Lỗi: "License not accepted"

```powershell
C:\src\flutter\bin\flutter.bat doctor --android-licenses
```
Nhấn **y** cho tất cả licenses

### Lỗi: "Could not find adb"

**Giải pháp:**
1. Mở Android Studio
2. **Tools** > **SDK Manager** > **SDK Tools**
3. Check ✅ **Android SDK Platform-Tools**
4. Nhấn **Apply**

### Lỗi build: "Execution failed for task ':app:lintVitalRelease'"

Thêm vào `android/app/build.gradle`:
```gradle
android {
    lintOptions {
        checkReleaseBuilds false
    }
}
```

### APK không cài được trên điện thoại

**Kiểm tra:**
1. Bật "Install from unknown sources" trong Settings
2. Đảm bảo file APK không bị corrupt (download lại nếu cần)
3. Điện thoại phải Android 5.0 trở lên
4. Có đủ dung lượng trống (~100MB)

### App bị crash khi mở

**Debug:**
```powershell
# Kết nối điện thoại qua USB
# Xem logs khi app crash
adb logcat | Select-String "flutter"
```

## 📝 Các Lệnh Hữu Ích

```powershell
# Kiểm tra Flutter doctor
C:\src\flutter\bin\flutter.bat doctor -v

# Xem devices kết nối
C:\src\flutter\bin\flutter.bat devices

# Clean build
C:\src\flutter\bin\flutter.bat clean

# Build release APK
C:\src\flutter\bin\flutter.bat build apk --release

# Build split APKs
C:\src\flutter\bin\flutter.bat build apk --release --split-per-abi

# Build app bundle (cho Google Play)
C:\src\flutter\bin\flutter.bat build appbundle --release

# Cài APK lên device
C:\src\flutter\bin\flutter.bat install

# Chạy app trực tiếp lên device
C:\src\flutter\bin\flutter.bat run --release

# Xem logs
adb logcat

# Gỡ app
adb uninstall com.example.mobile
```

## 🎯 Timeline Ước Tính

| Bước | Thời Gian | Ghi Chú |
|------|-----------|---------|
| Download Android Studio | 5-15 phút | Tùy tốc độ internet |
| Cài đặt Android Studio | 5-10 phút | |
| Setup wizard + Download SDK | 15-30 phút | Lần đầu tiên |
| Accept licenses | 2 phút | |
| Build APK lần đầu | 5-15 phút | Download Gradle dependencies |
| Cài APK lên điện thoại | 1-2 phút | |
| **Tổng** | **~45-90 phút** | Cho lần đầu tiên |

Các lần build sau chỉ mất 1-3 phút!

## ✅ Checklist

- [ ] Download Android Studio
- [ ] Cài đặt Android Studio với Standard installation
- [ ] Accept tất cả Android licenses
- [ ] Chạy `flutter doctor` - thấy ✅ cho Android toolchain
- [ ] Build APK thành công
- [ ] File APK tồn tại trong `build/app/outputs/flutter-apk/`
- [ ] Cài APK lên điện thoại
- [ ] App mở được và hiện login screen
- [ ] Đăng nhập thành công với admin/password
- [ ] Test thêm camera và xem video

## 📞 Cần Trợ Giúp?

Nếu gặp vấn đề:
1. Copy toàn bộ error message
2. Chạy `flutter doctor -v` và copy output
3. Check file log trong terminal
4. Thử clean build và build lại

Chúc bạn build APK thành công! 🎉
