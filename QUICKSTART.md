# 🚀 Quick Start Guide

## Bắt đầu nhanh trong 5 phút!

### 1️⃣ Prerequisites

Đảm bảo bạn đã cài đặt:
- ✅ Flutter SDK (3.0+)
- ✅ Android Studio hoặc Xcode
- ✅ VS Code (optional)

Nếu chưa có Flutter, xem [SETUP.md](SETUP.md) để cài đặt chi tiết.

### 2️⃣ Install Dependencies

```bash
cd c:\workspace\mobile
flutter pub get
```

### 3️⃣ Run App

**Trên Android Emulator:**
```bash
flutter run
```

**Trên iOS Simulator (macOS only):**
```bash
flutter run -d ios
```

**Trên thiết bị thật:**
```bash
# Kết nối USB và enable USB debugging
flutter devices
flutter run
```

### 4️⃣ Thêm Camera Đầu Tiên

1. **Nhấn nút "+" (Thêm Camera)** ở góc dưới phải

2. **Điền thông tin camera:**
   - Tên: `Demo Camera`
   - Loại: Chọn `RTSP`
   - URL: Copy một trong các URL demo sau:
     ```
     rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
     ```
     hoặc
     ```
     rtsp://demo.kuisioner.com:554/live
     ```
   - Username/Password: Bỏ trống (không cần cho demo)

3. **Nhấn "Lưu"**

4. **Nhấn vào thẻ camera** để xem stream

### 5️⃣ Thêm Camera Thật Của Bạn

**Chuẩn bị:**
1. Đảm bảo camera và điện thoại cùng mạng WiFi
2. Biết IP address của camera (ví dụ: `192.168.1.100`)
3. Có username và password camera

**Các bước:**
1. Nhấn nút "+"
2. Nhập thông tin:
   - Tên: `Camera Cửa Trước` (hoặc tên bạn muốn)
   - Loại: `RTSP` (hoặc `HLS` nếu camera hỗ trợ)
   - URL: Xem format theo hãng camera trong [CAMERA_URLS.md](CAMERA_URLS.md)
   
   **Ví dụ URL phổ biến:**
   ```
   # Hikvision
   rtsp://username:password@192.168.1.100:554/Streaming/Channels/101
   
   # Dahua
   rtsp://username:password@192.168.1.100:554/cam/realmonitor?channel=1&subtype=0
   
   # Generic ONVIF
   rtsp://username:password@192.168.1.100:554/profile0
   ```
   
   - Username: `admin` (hoặc username của bạn)
   - Password: `your_password`

3. Nhấn "Lưu"

### 6️⃣ Test URL Camera (Optional)

**Trước khi thêm vào app, test URL với VLC Desktop:**

1. Download VLC: https://www.videolan.org/vlc/
2. Mở VLC → Media → Open Network Stream
3. Paste URL của bạn:
   ```
   rtsp://admin:password@192.168.1.100:554/stream
   ```
4. Nếu VLC phát được → URL đúng, thêm vào app

### 7️⃣ Tính năng chính

**Single View (Xem 1 camera):**
- Nhấn vào thẻ camera
- Điều khiển: Play/Pause, Snapshot, Reconnect, Fullscreen

**Multi-View (Xem nhiều camera):**
- Nhấn icon Grid ở AppBar
- Chọn layout: 2x2, 3x3, 4x4
- Tap vào camera để xem fullscreen

**Auto Discovery:**
- Nhấn icon WiFi ở AppBar
- App sẽ tự động tìm camera trong mạng

## ⚡ Quick Tips

### Không kết nối được?

1. **Check network**: Camera và phone cùng WiFi
2. **Test URL với VLC trước**
3. **Check firewall**: Tắt tạm để test
4. **Verify username/password**
5. **Try substream URL** (thường ổn định hơn mainstream)

### Camera lag/giật?

1. Dùng substream thay vì mainstream
2. Giảm số camera trong multi-view
3. Check băng thông WiFi

### Tìm URL của camera?

Xem chi tiết trong [CAMERA_URLS.md](CAMERA_URLS.md) với 10+ hãng camera phổ biến.

## 📚 Đọc thêm

- **[README.md](README.md)** - Hướng dẫn đầy đủ
- **[SETUP.md](SETUP.md)** - Cài đặt Flutter chi tiết
- **[CAMERA_URLS.md](CAMERA_URLS.md)** - URL theo từng hãng
- **[BUILD.md](BUILD.md)** - Build APK/iOS
- **[TECHNICAL.md](TECHNICAL.md)** - Tài liệu kỹ thuật

## 🆘 Cần trợ giúp?

1. Đọc phần **Troubleshooting** trong [README.md](README.md)
2. Check **Common Issues** trong [SETUP.md](SETUP.md)
3. Xem **Camera URL formats** trong [CAMERA_URLS.md](CAMERA_URLS.md)

## 🎯 Checklist

Đã xong các bước này chưa?

- [ ] Flutter đã cài đặt và chạy `flutter doctor`
- [ ] Dependencies đã install (`flutter pub get`)
- [ ] App chạy được trên emulator/device
- [ ] Đã test với demo URL
- [ ] Đã thêm camera thật của mình
- [ ] Camera stream phát thành công

**Hoàn thành? Chúc mừng! 🎉**

Giờ bạn có thể:
- Thêm nhiều camera
- Xem multi-view
- Chụp snapshot
- Export/Import danh sách

---

**Build APK để cài trên điện thoại:**
```bash
flutter build apk --release
```

APK nằm tại: `build/app/outputs/flutter-apk/app-release.apk`
