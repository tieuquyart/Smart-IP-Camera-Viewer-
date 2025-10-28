# ✅ Project Checklist

## 📋 Setup Checklist

### Flutter Environment
- [ ] Flutter SDK đã cài đặt
- [ ] `flutter doctor` chạy thành công (tất cả ✓)
- [ ] Android Studio hoặc Xcode đã cài
- [ ] VS Code + Flutter extension (optional)
- [ ] Android Emulator hoặc iOS Simulator đã setup
- [ ] Device thật đã kết nối và enable USB debugging

### Project Setup
- [ ] Clone/Download project về máy
- [ ] Chạy `flutter pub get` thành công
- [ ] Không có error trong `flutter analyze`
- [ ] Build debug APK thành công
- [ ] App chạy được trên emulator
- [ ] App chạy được trên device thật

## 🎯 Feature Testing Checklist

### Camera Management
- [ ] Thêm camera mới thành công
- [ ] Thông tin camera được lưu
- [ ] Chỉnh sửa camera thành công
- [ ] Xóa camera với confirmation
- [ ] Xóa tất cả camera
- [ ] App restart vẫn giữ danh sách

### Video Streaming
- [ ] Play demo RTSP URL thành công
- [ ] Play camera thật thành công
- [ ] Video smooth, không giật
- [ ] Play/Pause hoạt động
- [ ] Reconnect hoạt động khi lỗi
- [ ] Fullscreen mode hoạt động
- [ ] Rotate landscape/portrait OK

### Multi-View
- [ ] Multi-view screen hiển thị đúng
- [ ] 2x2 grid hoạt động
- [ ] 3x3 grid hoạt động
- [ ] 4x4 grid hoạt động
- [ ] Tap vào camera để expand
- [ ] Refresh all cameras hoạt động
- [ ] Auto reconnect khi lỗi

### Discovery
- [ ] Scan network hoạt động
- [ ] Tìm thấy camera trong LAN (nếu có)
- [ ] Hiển thị danh sách discovered cameras
- [ ] Thêm discovered camera vào list

### Storage & Security
- [ ] Password được lưu encrypted
- [ ] App restart vẫn giữ credentials
- [ ] URL được masked trong UI
- [ ] Export cameras thành công
- [ ] Import cameras thành công
- [ ] Không log password ra console

### UI/UX
- [ ] Light theme hoạt động tốt
- [ ] Dark theme hoạt động tốt
- [ ] Theme tự động theo system
- [ ] Loading states hiển thị đúng
- [ ] Error messages rõ ràng
- [ ] Animations smooth
- [ ] Responsive trên nhiều màn hình
- [ ] Icons và labels đúng

### Camera Features
- [ ] Snapshot chụp được (placeholder OK)
- [ ] Camera info dialog hiển thị đúng
- [ ] Status online/offline chính xác
- [ ] Type badge (RTSP/HLS) đúng
- [ ] Timestamp hiển thị đúng

## 🔧 Build Checklist

### Android Build
- [ ] Debug APK build thành công
- [ ] Release APK build thành công
- [ ] APK size hợp lý (< 50MB)
- [ ] Install APK trên device thành công
- [ ] App chạy smooth trên device
- [ ] Permissions được request đúng
- [ ] Cleartext traffic allowed (cho local camera)
- [ ] Hardware acceleration hoạt động

### iOS Build (nếu có macOS)
- [ ] Pods install thành công
- [ ] Debug build thành công
- [ ] Archive build thành công
- [ ] Permissions trong Info.plist đủ
- [ ] Local network permission OK
- [ ] Bonjour services configured

## 📱 Device Testing

### Android Devices
- [ ] Android 5.0 (API 21) - Minimum
- [ ] Android 8.0 (API 26)
- [ ] Android 10 (API 29)
- [ ] Android 12+ (API 31+)
- [ ] Tablet layout OK
- [ ] Khác screen sizes OK

### iOS Devices (nếu có)
- [ ] iOS 12.0 - Minimum
- [ ] iOS 14.x
- [ ] iOS 15.x
- [ ] iOS 16.x
- [ ] iPad layout OK

## 🎥 Camera Testing

### Demo URLs
- [ ] Big Buck Bunny RTSP
- [ ] Other public RTSP streams
- [ ] HLS demo streams

### Real Cameras
- [ ] Hikvision camera
- [ ] Dahua camera
- [ ] Generic ONVIF camera
- [ ] Other brand cameras
- [ ] Mainstream quality
- [ ] Substream quality
- [ ] TCP RTSP
- [ ] UDP RTSP (optional)

## 🚀 Performance Testing

- [ ] App start time < 3s
- [ ] Video start time < 5s
- [ ] Single camera smooth (60fps UI)
- [ ] Multi-view 4 cameras smooth
- [ ] Multi-view 9 cameras acceptable
- [ ] Memory usage < 200MB (single)
- [ ] Memory usage < 500MB (multi 9)
- [ ] No memory leaks after 30min
- [ ] Battery drain acceptable
- [ ] Network usage reasonable

## 🔐 Security Testing

- [ ] Passwords không hiển thị plaintext
- [ ] Credentials encrypted in storage
- [ ] No credentials in logs
- [ ] Export không chứa password
- [ ] HTTPS support hoạt động
- [ ] SSL/TLS validation (optional)

## 🐛 Bug Testing

### Edge Cases
- [ ] No network - hiển thị error đúng
- [ ] Wrong URL - error message rõ ràng
- [ ] Wrong credentials - thông báo đúng
- [ ] Camera offline - status đúng
- [ ] Rotate khi đang play
- [ ] Minimize/Maximize app
- [ ] Low battery mode
- [ ] Background/Foreground
- [ ] Kill app và reopen
- [ ] Device restart

### Stress Testing
- [ ] Thêm 50+ cameras
- [ ] Delete all 50 cameras
- [ ] Play/Stop 100 lần
- [ ] Switch cameras nhanh
- [ ] Chạy liên tục 1 giờ
- [ ] Chạy liên tục 24 giờ (optional)

## 📝 Documentation Checklist

- [ ] README.md đầy đủ
- [ ] QUICKSTART.md ngắn gọn
- [ ] SETUP.md chi tiết
- [ ] CAMERA_URLS.md có examples
- [ ] BUILD.md có instructions
- [ ] TECHNICAL.md cho developers
- [ ] CHANGELOG.md updated
- [ ] LICENSE file có
- [ ] Comments trong code đủ

## 🎯 Pre-Release Checklist

### Code Quality
- [ ] `flutter analyze` không có warnings
- [ ] `flutter test` pass tất cả
- [ ] Code formatted (`flutter format .`)
- [ ] No debug prints
- [ ] No TODOs critical
- [ ] Version number updated

### Assets & Branding
- [ ] App icon đẹp
- [ ] App name đúng
- [ ] Bundle ID/Package name đúng
- [ ] Splash screen OK
- [ ] Colors consistent

### Store Preparation (nếu publish)
- [ ] Screenshots đẹp (phone + tablet)
- [ ] Feature graphic
- [ ] App description
- [ ] Privacy policy
- [ ] Release notes
- [ ] Promo video (optional)

### Final Build
- [ ] Release build signed
- [ ] ProGuard enabled (Android)
- [ ] Optimize images
- [ ] Remove unused resources
- [ ] Test install trên device sạch
- [ ] APK/IPA size check

## 📊 Metrics Checklist

- [ ] App size < 50MB
- [ ] Cold start < 3s
- [ ] Hot reload < 1s
- [ ] UI frame rate 60fps
- [ ] Video start < 5s
- [ ] Network latency < 2s
- [ ] Memory < 200MB (single)
- [ ] Battery drain acceptable

## ✅ Final Approval

- [ ] All critical tests passed
- [ ] No blocker bugs
- [ ] Performance acceptable
- [ ] Documentation complete
- [ ] Ready for distribution

---

## 🎉 When All Checked

**Congratulations!** 🎊

Your Smart IP Camera Viewer app is ready!

Next steps:
1. Share with beta testers
2. Gather feedback
3. Iterate improvements
4. Publish to stores (optional)

---

**Current Status**: ⬜ Not Started | 🟨 In Progress | ✅ Complete

**Last Updated**: 2025-10-28
