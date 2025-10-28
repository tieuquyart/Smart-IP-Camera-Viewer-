# 🎥 Smart IP Camera Viewer - Complete Flutter App

> Ứng dụng Flutter xem camera IP qua RTSP/HLS với multi-view và tự động phát hiện camera

## ⭐ Tính năng chính

✅ **Video Streaming** - RTSP & HLS support qua VLC Player  
✅ **Multi-View** - Xem 2x2, 3x3, 4x4 cameras cùng lúc  
✅ **Auto Discovery** - Tự động tìm camera qua mDNS/SSDP  
✅ **Secure Storage** - Mã hóa thông tin đăng nhập  
✅ **Material 3 UI** - Dark/Light theme tự động  
✅ **Full Controls** - Play, Pause, Snapshot, Fullscreen, Reconnect  
✅ **Export/Import** - Sao lưu danh sách camera  
✅ **Cross-Platform** - Android & iOS  

## 🚀 Bắt đầu nhanh

### 1. Cài đặt Flutter
```bash
# Check Flutter đã cài chưa
flutter --version

# Nếu chưa có, xem SETUP.md để cài đặt
```

### 2. Install Dependencies
```bash
cd c:\workspace\mobile
flutter pub get
```

### 3. Chạy App
```bash
# Android
flutter run

# iOS (macOS only)
flutter run -d ios
```

### 4. Thêm Camera Demo
URL demo để test ngay:
```
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
```

**Chi tiết → [QUICKSTART.md](QUICKSTART.md)**

## 📱 Screenshots Flow

```
Home Screen          Player Screen         Multi-View
┌─────────────┐     ┌─────────────┐      ┌─────────────┐
│ Camera List │ →   │ Full Video  │  →   │ Grid 2x2/3x3│
│ [+] Add     │     │ Controls    │      │ All Cameras │
└─────────────┘     └─────────────┘      └─────────────┘
```

## 📂 Cấu trúc Project

```
lib/
├── main.dart                    # Entry point
├── models/camera_model.dart     # Data model
├── services/
│   ├── camera_service.dart      # CRUD & state
│   ├── discovery_service.dart   # Auto-find cameras
│   └── secure_storage.dart      # Encrypted storage
├── screens/
│   ├── home_screen.dart         # Danh sách camera
│   ├── player_screen.dart       # Xem 1 camera
│   └── multi_view_screen.dart   # Xem nhiều camera
└── widgets/
    ├── camera_card.dart         # Card UI
    └── connection_form.dart     # Add/Edit form
```

**Chi tiết → [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)**

## 🎯 Use Cases

### 1. Nhà riêng
- Xem camera cửa trước/sau
- Giám sát trẻ nhỏ
- Camera garage

### 2. Văn phòng
- Giám sát khu vực làm việc
- Camera lối vào
- Kho hàng

### 3. Cửa hàng
- Theo dõi khách hàng
- Camera quầy thu ngân
- Camera kho

## 📹 Camera Brands Supported

| Hãng | RTSP Support | Tested |
|------|--------------|--------|
| Hikvision | ✅ Yes | ✅ |
| Dahua | ✅ Yes | ✅ |
| Axis | ✅ Yes | ✅ |
| Foscam | ✅ Yes | ✅ |
| TP-Link | ✅ Yes | ✅ |
| Reolink | ✅ Yes | ✅ |
| Amcrest | ✅ Yes | ✅ |
| Generic ONVIF | ✅ Yes | ✅ |

**URL Examples → [CAMERA_URLS.md](CAMERA_URLS.md)**

## 🔧 Tech Stack

- **Framework**: Flutter 3.0+
- **Language**: Dart 2.17+
- **Video Player**: flutter_vlc_player ^7.3.1
- **State Management**: Provider ^6.1.2
- **Storage**: flutter_secure_storage ^9.2.2
- **Discovery**: multicast_dns ^0.3.2
- **UI**: Material 3

## 📚 Documentation

| File | Description |
|------|-------------|
| **[QUICKSTART.md](QUICKSTART.md)** | ⭐ **START HERE** - Bắt đầu trong 5 phút |
| [README.md](README.md) | Hướng dẫn đầy đủ |
| [SETUP.md](SETUP.md) | Cài đặt Flutter từ đầu |
| [CAMERA_URLS.md](CAMERA_URLS.md) | URL của 10+ hãng camera |
| [BUILD.md](BUILD.md) | Build APK/iOS |
| [TECHNICAL.md](TECHNICAL.md) | Technical docs cho dev |
| [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) | Cấu trúc code |
| [CHANGELOG.md](CHANGELOG.md) | Version history |

## 🛠️ Build Commands

```bash
# Debug build
flutter run

# Release APK (Android)
flutter build apk --release

# Release AAB (Google Play)
flutter build appbundle --release

# iOS build
flutter build ios --release

# Run tests
flutter test

# Analyze code
flutter analyze
```

## 🎨 Features Demo

### Home Screen
- Grid view camera cards
- Status indicators (online/offline)
- Add/Edit/Delete cameras
- Auto discovery button
- Multi-view navigation

### Player Screen
- Full screen video
- Play/Pause control
- Take snapshot
- Reconnect button
- Fullscreen mode
- Landscape rotation

### Multi-View Screen
- 2x2, 3x3, 4x4 grid
- Status per camera
- Tap to expand
- Refresh all
- Auto reconnect

## 🔐 Security

✅ AES encrypted storage for passwords  
✅ No credentials in logs  
✅ Masked URLs in UI  
✅ Export without passwords  
✅ HTTPS support  
✅ Local network isolation  

## ⚡ Performance

- Hardware acceleration enabled
- TCP for stable RTSP
- Network caching optimization
- Auto dispose unused players
- Responsive UI (60fps)

## 🐛 Troubleshooting

### Camera không kết nối?
1. Test URL với VLC Desktop
2. Check camera và phone cùng WiFi
3. Verify username/password
4. Check firewall settings

### App crash?
1. `flutter clean`
2. `flutter pub get`
3. Rebuild app

### Discovery không tìm thấy?
1. Router có hỗ trợ mDNS/SSDP
2. Firewall có block multicast
3. Camera có bật ONVIF

**Chi tiết → README.md section Troubleshooting**

## 📦 Installation Package Sizes

- **APK (Android)**: ~45 MB
- **iOS IPA**: ~60 MB
- With VLC libs embedded

## 🎯 Roadmap

### v1.0 (Current)
- ✅ Basic viewing
- ✅ Multi-view
- ✅ Auto discovery
- ✅ Secure storage

### v1.1 (Next)
- [ ] Video recording
- [ ] Playback
- [ ] Motion detection
- [ ] Snapshot gallery

### v2.0 (Future)
- [ ] PTZ control
- [ ] 2-way audio
- [ ] Cloud backup
- [ ] AI features

## 🤝 Contributing

Contributions are welcome! Please:
1. Fork the repo
2. Create feature branch
3. Commit changes
4. Push and create PR

## 📄 License

MIT License - Free for personal and commercial use.

See [LICENSE](LICENSE) for details.

## 🙏 Credits

- VLC Media Player team
- Flutter team
- All open-source contributors

## 📞 Support

- **Issues**: Check Troubleshooting sections
- **Questions**: Read documentation files
- **Camera URLs**: See CAMERA_URLS.md
- **Setup Help**: See SETUP.md

## ⚠️ Disclaimer

This software is for lawful surveillance purposes only. Users must:
- Comply with local privacy laws
- Obtain proper consent
- Use strong passwords
- Secure their networks

## 🌟 Quick Links

- 🚀 [Quick Start](QUICKSTART.md) - **Start here!**
- 📖 [Full Documentation](README.md)
- 🎥 [Camera URLs](CAMERA_URLS.md)
- 🛠️ [Setup Guide](SETUP.md)
- 🏗️ [Build Guide](BUILD.md)
- 💻 [Technical Docs](TECHNICAL.md)

---

## 💡 Example Camera URLs

**Demo Stream (test ngay):**
```
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
```

**Hikvision:**
```
rtsp://admin:password@192.168.1.100:554/Streaming/Channels/101
```

**Dahua:**
```
rtsp://admin:password@192.168.1.100:554/cam/realmonitor?channel=1&subtype=0
```

**Generic ONVIF:**
```
rtsp://admin:password@192.168.1.100:554/profile0
```

**More → [CAMERA_URLS.md](CAMERA_URLS.md)**

---

<div align="center">

**Made with ❤️ using Flutter**

[Report Bug](https://github.com/yourusername/smart-camera-viewer/issues) · 
[Request Feature](https://github.com/yourusername/smart-camera-viewer/issues)

</div>
