# Hướng dẫn Build và Deploy

## Build cho Android

### Debug Build
```bash
flutter run
```

### Release APK
```bash
flutter build apk --release
```
APK sẽ được tạo tại: `build/app/outputs/flutter-apk/app-release.apk`

### Release App Bundle (cho Google Play)
```bash
flutter build appbundle --release
```

### Cài đặt APK lên thiết bị
```bash
flutter install
```

## Build cho iOS

### Requirements
- macOS với Xcode đã cài đặt
- Apple Developer Account (cho release)

### Debug Build
```bash
flutter run -d ios
```

### Release Build
```bash
flutter build ios --release
```

### Mở Xcode để Archive
```bash
open ios/Runner.xcworkspace
```

## Các vấn đề thường gặp

### Android

**Lỗi: Gradle build failed**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

**Lỗi: MultiDex**
- Đã được cấu hình sẵn trong `build.gradle` với `multiDexEnabled true`

**Lỗi: Cleartext traffic not permitted**
- Đã được cấu hình sẵn với `android:usesCleartextTraffic="true"` trong AndroidManifest

### iOS

**Lỗi: Pod install failed**
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

**Lỗi: Code signing**
- Mở Xcode và cấu hình Team trong Signing & Capabilities

## Permissions

### Android (đã cấu hình)
- INTERNET
- ACCESS_NETWORK_STATE
- ACCESS_WIFI_STATE
- CHANGE_WIFI_MULTICAST_STATE (cho mDNS)
- WRITE_EXTERNAL_STORAGE (chụp ảnh)
- READ_EXTERNAL_STORAGE

### iOS (cần thêm vào Info.plist nếu cần)
```xml
<key>NSCameraUsageDescription</key>
<string>App needs camera access</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>App needs photo library access to save snapshots</string>
<key>NSLocalNetworkUsageDescription</key>
<string>App needs local network access to discover cameras</string>
```

## Performance Tips

1. **Giảm số camera trong multi-view** nếu thiết bị yếu
2. **Sử dụng substream** thay vì mainstream khi xem nhiều camera
3. **Tắt auto-play** nếu không cần thiết
4. **Hardware acceleration** đã được bật mặc định (`HwAcc.full`)

## Testing URLs

### RTSP Demo Streams
```
# Big Buck Bunny (stable)
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4

# Demo stream
rtsp://demo.kuisioner.com:554/live
```

### HLS Demo Streams
```
# Apple Test Stream
https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8

# Sintel
http://sample.vodobox.net/skate_phantom_flex_4k/skate_phantom_flex_4k.m3u8
```

## Troubleshooting VLC Player

### Stream không phát
1. Test URL trên VLC Desktop Player trước
2. Đảm bảo device và camera cùng network
3. Check firewall settings
4. Verify username/password

### Lag/Buffering
- Giảm resolution từ camera settings
- Tăng network caching trong VlcPlayerOptions
- Sử dụng RTSP over TCP thay vì UDP

### Memory Issues
- Dispose controllers khi không dùng
- Limit số camera trong multi-view
- Restart app định kỳ khi xem lâu

## Release Checklist

- [ ] Đổi `applicationId` trong `android/app/build.gradle`
- [ ] Cập nhật `version` trong `pubspec.yaml`
- [ ] Đổi icon app
- [ ] Config signing key cho Android
- [ ] Test trên thiết bị thật
- [ ] Test với camera thật (không chỉ demo)
- [ ] Kiểm tra permissions
- [ ] Test dark/light theme
- [ ] Test rotation/fullscreen
- [ ] Test export/import cameras
