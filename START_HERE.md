# 🎬 START HERE - Smart IP Camera Viewer

## 👋 Chào mừng!

Bạn vừa nhận được một ứng dụng Flutter hoàn chỉnh để xem camera IP qua RTSP/HLS!

## ⚡ 3 Bước để bắt đầu

### 1️⃣ Cài Flutter (nếu chưa có)

**Kiểm tra:**
```bash
flutter --version
```

**Nếu chưa có Flutter:**
- Xem hướng dẫn chi tiết: **[SETUP.md](SETUP.md)**
- Hoặc: https://docs.flutter.dev/get-started/install

### 2️⃣ Install Dependencies

```bash
cd c:\workspace\mobile
flutter pub get
```

### 3️⃣ Chạy App

```bash
flutter run
```

**Done! 🎉**

## 📚 Đọc gì tiếp theo?

### Người dùng thường
1. **[QUICKSTART.md](QUICKSTART.md)** ⭐ - Hướng dẫn sử dụng cơ bản (5 phút)
2. **[CAMERA_URLS.md](CAMERA_URLS.md)** - URL của các hãng camera
3. **[README.md](README.md)** - Hướng dẫn đầy đủ

### Developers
1. **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** - Cấu trúc code
2. **[TECHNICAL.md](TECHNICAL.md)** - Technical docs
3. **[BUILD.md](BUILD.md)** - Build APK/iOS

### Tất cả
- **[INDEX.md](INDEX.md)** - Tổng quan toàn bộ project

## 🎯 Thử ngay với Demo Camera

URL demo (không cần login):
```
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
```

**Cách thêm:**
1. Chạy app
2. Nhấn nút "+" (Thêm Camera)
3. Điền:
   - Tên: `Demo Camera`
   - Loại: `RTSP`
   - URL: paste URL trên
4. Nhấn "Lưu"
5. Nhấn vào thẻ camera → xem video!

## 📱 Platform Support

| Platform | Status |
|----------|--------|
| Android | ✅ Full support (API 21+) |
| iOS | ✅ Full support (iOS 12.0+) |
| Web | ❌ Not supported |
| Desktop | ⚠️ Not tested |

## 🎨 Tính năng chính

✅ RTSP/HLS streaming  
✅ Multi-view (2x2, 3x3, 4x4)  
✅ Auto discovery (mDNS/SSDP)  
✅ Secure storage  
✅ Dark/Light theme  
✅ Fullscreen mode  
✅ Snapshot  
✅ Export/Import  

## 🔧 Quick Commands

```bash
# Run app
flutter run

# Build APK
flutter build apk --release

# Run tests
flutter test

# Code analysis
flutter analyze

# Format code
flutter format .
```

## 📂 Cấu trúc Files

```
📁 smart_ip_camera_viewer/
│
├── 📄 START_HERE.md          ← You are here! ⭐
├── 📄 QUICKSTART.md          ← Đọc tiếp
├── 📄 README.md              ← Hướng dẫn đầy đủ
├── 📄 CAMERA_URLS.md         ← URL examples
├── 📄 SETUP.md               ← Flutter setup
├── 📄 BUILD.md               ← Build guide
├── 📄 TECHNICAL.md           ← For developers
├── 📄 PROJECT_STRUCTURE.md   ← Code structure
├── 📄 CHECKLIST.md           ← Testing checklist
├── 📄 CHANGELOG.md           ← Version history
├── 📄 LICENSE                ← MIT License
│
├── 📁 lib/                   ← Flutter code
├── 📁 android/               ← Android config
├── 📁 ios/                   ← iOS config
└── 📁 test/                  ← Tests
```

## ❓ FAQ

### Q: Tôi không có Flutter, bắt đầu từ đâu?
**A:** Đọc [SETUP.md](SETUP.md) để cài Flutter từ đầu.

### Q: Tìm URL camera ở đâu?
**A:** Xem [CAMERA_URLS.md](CAMERA_URLS.md) với 10+ hãng camera phổ biến.

### Q: App chạy nhưng không kết nối camera?
**A:** 
1. Test URL với VLC Desktop trước
2. Check camera và phone cùng WiFi
3. Verify username/password

### Q: Build APK như thế nào?
**A:** Xem [BUILD.md](BUILD.md) hoặc chạy:
```bash
flutter build apk --release
```

### Q: Muốn customize app?
**A:** Đọc [TECHNICAL.md](TECHNICAL.md) để hiểu cấu trúc code.

## 🆘 Gặp vấn đề?

1. **Flutter không chạy?**
   - Đọc [SETUP.md](SETUP.md)
   - Chạy `flutter doctor`

2. **Camera không kết nối?**
   - Đọc README.md → Troubleshooting
   - Test với VLC Desktop

3. **Build lỗi?**
   - Chạy `flutter clean`
   - Chạy `flutter pub get`
   - Build lại

4. **Không tìm thấy URL camera?**
   - Xem [CAMERA_URLS.md](CAMERA_URLS.md)
   - Dùng ONVIF Device Manager

## ✅ Checklist nhanh

- [ ] Flutter đã cài đặt
- [ ] `flutter pub get` thành công
- [ ] App chạy được
- [ ] Đã test với demo URL
- [ ] Đọc QUICKSTART.md

**Xong? → Chuyển sang [QUICKSTART.md](QUICKSTART.md) ⭐**

## 🎯 Roadmap học

```
1. START_HERE.md      (You are here!)
        ↓
2. QUICKSTART.md      (5 min)
        ↓
3. CAMERA_URLS.md     (Tìm URL camera)
        ↓
4. README.md          (Full docs)
        ↓
5. BUILD.md           (Build APK)
```

**Cho Developers:**
```
1. PROJECT_STRUCTURE.md
        ↓
2. TECHNICAL.md
        ↓
3. Code trong lib/
```

## 🌟 Tips

💡 **Tip 1**: Test với demo URL trước khi dùng camera thật  
💡 **Tip 2**: Dùng substream cho multi-view (ít lag hơn)  
💡 **Tip 3**: Test URL với VLC Desktop trước  
💡 **Tip 4**: Camera và phone phải cùng WiFi  
💡 **Tip 5**: Đọc docs của hãng camera để biết URL chính xác  

## 🚀 Let's Go!

Bạn đã sẵn sàng! Hãy:

1. ✅ Chạy `flutter pub get`
2. ✅ Chạy `flutter run`
3. ✅ Thêm demo camera
4. ✅ Xem video streaming!

**Questions?** → Đọc các file .md trong project

**Ready?** → [QUICKSTART.md](QUICKSTART.md) ⭐

---

<div align="center">

### 🎥 Happy Streaming! 📹

Made with ❤️ using Flutter

**[QUICKSTART →](QUICKSTART.md)**

</div>
