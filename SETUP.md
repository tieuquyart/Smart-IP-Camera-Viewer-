# 🚀 Hướng dẫn Setup Project

## Bước 1: Cài đặt Flutter

### Windows

1. **Download Flutter SDK**
   - Truy cập: https://docs.flutter.dev/get-started/install/windows
   - Download Flutter SDK (stable channel)
   - Giải nén vào `C:\src\flutter` (hoặc thư mục bạn chọn)

2. **Thêm Flutter vào PATH**
   - Mở "Edit environment variables"
   - Thêm `C:\src\flutter\bin` vào PATH
   - Mở PowerShell mới và kiểm tra:
   ```powershell
   flutter --version
   ```

3. **Run Flutter Doctor**
   ```bash
   flutter doctor
   ```
   
   Cài đặt các tools thiếu:
   - ✅ Flutter SDK
   - ✅ Android Studio (cho Android development)
   - ✅ VS Code (optional)
   - ✅ Android SDK & Tools
   - ✅ Chrome (cho web)

### macOS

1. **Download Flutter SDK**
   ```bash
   cd ~/development
   curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.16.0-stable.zip
   unzip flutter_macos_arm64_3.16.0-stable.zip
   ```

2. **Thêm vào PATH** (thêm vào `~/.zshrc` hoặc `~/.bash_profile`)
   ```bash
   export PATH="$PATH:`pwd`/flutter/bin"
   source ~/.zshrc
   ```

3. **Run Flutter Doctor**
   ```bash
   flutter doctor
   ```

### Linux

```bash
sudo snap install flutter --classic
flutter doctor
```

## Bước 2: Cài đặt Android Studio

1. Download từ: https://developer.android.com/studio
2. Install Android Studio
3. Mở Android Studio → Settings → Plugins
4. Install plugins:
   - ✅ Flutter
   - ✅ Dart

5. Settings → Appearance & Behavior → System Settings → Android SDK
   - Cài Android SDK Platform (API 34)
   - Cài Android SDK Build-Tools
   - Cài Android SDK Command-line Tools

6. Tạo Android Emulator (AVD):
   - Tools → Device Manager
   - Create Virtual Device
   - Chọn Pixel 7 (hoặc tùy chọn)
   - Download system image (API 34)

## Bước 3: Setup Project

1. **Clone/Download project này**

2. **Mở terminal tại thư mục project**

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Kiểm tra cấu hình**
   ```bash
   flutter doctor -v
   ```

## Bước 4: Chạy App

### Trên Emulator

1. **Start emulator**
   ```bash
   flutter emulators
   flutter emulators --launch <emulator_id>
   ```

2. **Run app**
   ```bash
   flutter run
   ```

### Trên thiết bị thật (Android)

1. **Enable Developer Options** trên điện thoại:
   - Settings → About Phone
   - Tap "Build Number" 7 lần
   - Back → Developer Options
   - Enable "USB Debugging"

2. **Kết nối USB và run**
   ```bash
   flutter devices
   flutter run
   ```

### Trên iOS (chỉ macOS)

1. **Install Xcode** từ App Store

2. **Install CocoaPods**
   ```bash
   sudo gem install cocoapods
   ```

3. **Run trên simulator**
   ```bash
   open -a Simulator
   flutter run
   ```

4. **Run trên iPhone thật**
   - Cần Apple Developer Account
   - Mở `ios/Runner.xcworkspace` trong Xcode
   - Chọn team trong Signing & Capabilities
   - Connect iPhone và run từ Xcode

## Bước 5: Verify Setup

Chạy các lệnh sau để kiểm tra:

```bash
# Check Flutter
flutter --version

# Check devices
flutter devices

# Check dependencies
flutter pub get

# Run tests (if any)
flutter test

# Build APK (test)
flutter build apk --debug
```

## 🛠️ Cài đặt thêm (Optional)

### VS Code Extensions

1. Mở VS Code
2. Install extensions:
   - Flutter (Dart-Code.flutter)
   - Dart (Dart-Code.dart-code)
   - Flutter Snippets
   - Awesome Flutter Snippets

### Android SDK Tools (via command line)

```bash
# List SDK packages
flutter doctor --android-licenses

# Accept licenses
flutter doctor --android-licenses

# Install cmdline-tools
sdkmanager "cmdline-tools;latest"

# Install build tools
sdkmanager "build-tools;34.0.0"

# Install platform
sdkmanager "platforms;android-34"
```

## ⚠️ Common Issues

### Issue 1: Flutter not found
**Solution**: Add Flutter to PATH
```powershell
# Windows PowerShell (as Admin)
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", "User")
```

### Issue 2: Android licenses not accepted
**Solution**:
```bash
flutter doctor --android-licenses
```
Nhấn `y` để accept tất cả

### Issue 3: Gradle build failed
**Solution**:
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Issue 4: VLC Plugin error
**Solution**: VLC plugin chỉ hoạt động trên thiết bị thật hoặc emulator có Google Play. iOS Simulator cần thiết bị thật.

### Issue 5: Cleartext traffic blocked
**Solution**: Đã được fix trong `AndroidManifest.xml`:
```xml
android:usesCleartextTraffic="true"
```

## 📱 Test với Camera thật

1. **Tìm IP của camera**
   - Check trong router settings
   - Hoặc dùng app của hãng camera

2. **Enable RTSP trên camera**
   - Login vào web interface camera
   - Enable RTSP trong settings
   - Note lại username/password

3. **Test URL với VLC Desktop** trước khi dùng trong app
   ```
   rtsp://username:password@192.168.1.100:554/stream
   ```

4. **Add vào app và test**

## 🎯 Quick Start (TL;DR)

```bash
# 1. Cài Flutter (nếu chưa có)
# https://flutter.dev/docs/get-started/install

# 2. Clone project
cd c:\workspace\mobile

# 3. Install dependencies
flutter pub get

# 4. Run doctor
flutter doctor

# 5. Start emulator hoặc connect device

# 6. Run app
flutter run

# 7. Build APK
flutter build apk --release
```

## 🔗 Resources

- [Flutter Docs](https://docs.flutter.dev/)
- [Flutter VLC Player](https://pub.dev/packages/flutter_vlc_player)
- [RTSP Testing Tools](https://www.videolan.org/vlc/)
- [ONVIF Device Manager](https://sourceforge.net/projects/onvifdm/)

---

**Sau khi setup xong**, hãy đọc `README.md` để biết cách sử dụng app và `CAMERA_URLS.md` để biết URL của các hãng camera phổ biến.
