# Smart IP Camera Viewer

Ứng dụng Flutter xem camera IP qua RTSP/HLS với khả năng multi-view và tự động phát hiện camera trong mạng LAN.

## 📱 Tính năng

- ✅ **Xem trực tiếp video** từ camera IP qua RTSP hoặc HLS
- ✅ **Tự động phát hiện camera** trong mạng LAN qua mDNS/SSDP (UPnP)
- ✅ **Multi-view** - xem nhiều camera cùng lúc (2x2, 3x3, 4x4)
- ✅ **Material 3** UI với theme sáng/tối tự động
- ✅ **Lưu trữ bảo mật** thông tin đăng nhập bằng Flutter Secure Storage
- ✅ **Auto reconnect** khi mất kết nối
- ✅ **Fullscreen mode** - xem toàn màn hình
- ✅ **Snapshot** - chụp ảnh từ stream
- ✅ **Export/Import** danh sách camera

## 🏗️ Cấu trúc dự án

```
lib/
├── main.dart                       # Entry point
├── models/
│   └── camera_model.dart          # Model camera
├── services/
│   ├── camera_service.dart        # Quản lý danh sách camera
│   ├── discovery_service.dart     # Tự động phát hiện camera
│   └── secure_storage.dart        # Lưu trữ bảo mật
├── screens/
│   ├── home_screen.dart           # Màn hình chính
│   ├── player_screen.dart         # Xem 1 camera
│   └── multi_view_screen.dart     # Xem nhiều camera
└── widgets/
    ├── camera_card.dart           # Widget hiển thị thẻ camera
    └── connection_form.dart       # Form thêm/sửa camera
```

## 🚀 Cài đặt và chạy

### Yêu cầu
- Flutter SDK 3.0+
- Android SDK (cho Android)
- Xcode (cho iOS)

### Các bước cài đặt

1. **Clone hoặc tải project**

2. **Cài đặt dependencies**
```bash
flutter pub get
```

3. **Chạy trên thiết bị/emulator**
```bash
# Android
flutter run

# iOS
flutter run -d ios
```

## 📹 Hướng dẫn sử dụng

### Thêm camera mới

1. Nhấn nút **"Thêm Camera"** ở góc dưới phải
2. Điền thông tin:
   - **Tên camera**: Ví dụ "Camera cửa trước"
   - **Loại stream**: Chọn RTSP hoặc HLS
   - **URL**: Nhập URL đầy đủ của stream
   - **Username/Password**: (Tùy chọn) Nếu camera yêu cầu xác thực
3. Nhấn **"Lưu"**

### Ví dụ URL Demo

#### RTSP (khuyến nghị)
```
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
rtsp://demo.kuisioner.com:554/live
```

#### Định dạng URL phổ biến

**Hikvision:**
```
rtsp://username:password@192.168.1.100:554/Streaming/Channels/101
```

**Dahua:**
```
rtsp://username:password@192.168.1.100:554/cam/realmonitor?channel=1&subtype=0
```

**Generic ONVIF:**
```
rtsp://username:password@192.168.1.100:554/stream1
```

**HLS:**
```
http://192.168.1.100:8080/stream.m3u8
```

### Tự động tìm camera

1. Nhấn icon **🔍 WiFi** trên AppBar
2. App sẽ quét mạng LAN để tìm camera
3. Chọn camera từ danh sách được phát hiện

### Xem camera

- **Xem đơn**: Nhấn vào thẻ camera
- **Multi-view**: Nhấn icon Grid ở AppBar (khi có ít nhất 1 camera)

### Điều khiển Player

- **Play/Pause**: Tạm dừng/tiếp tục phát
- **Snapshot**: Chụp ảnh từ stream
- **Reconnect**: Kết nối lại khi bị lỗi
- **Fullscreen**: Xem toàn màn hình (xoay ngang)

## 🛠️ Troubleshooting

### Không kết nối được camera

1. **Kiểm tra URL**: Đảm bảo URL chính xác và có thể truy cập
2. **Kiểm tra mạng**: Camera và điện thoại cùng mạng LAN
3. **Username/Password**: Đảm bảo thông tin đăng nhập đúng
4. **Firewall**: Tắt firewall tạm thời để test
5. **Port**: Đảm bảo port không bị chặn (RTSP thường là 554)

### Camera lag hoặc giật

1. **Giảm độ phân giải** trên camera (nếu hỗ trợ substream)
2. **Kiểm tra băng thông** mạng
3. **Giảm số camera** trong multi-view

### Android không chạy

1. Kiểm tra `AndroidManifest.xml` đã có đủ permissions
2. Build lại project: `flutter clean && flutter pub get && flutter run`

## 🔒 Bảo mật

- ✅ Password được mã hóa bằng Flutter Secure Storage
- ✅ Không log password hoặc credentials ra console
- ✅ URL được mask khi hiển thị trên UI
- ✅ Export danh sách camera **không bao gồm password**

## 📦 Dependencies chính

```yaml
flutter_vlc_player: ^7.3.1          # Video player hỗ trợ RTSP/HLS
flutter_secure_storage: ^9.2.2      # Lưu trữ bảo mật
provider: ^6.1.2                    # State management
multicast_dns: ^0.3.2               # mDNS discovery
connectivity_plus: ^6.0.3           # Network status
```

## 🎯 Tính năng nâng cao (phát triển tiếp)

- [ ] Ghi hình và lưu local
- [ ] Phát lại video đã ghi
- [ ] PTZ control (nếu camera hỗ trợ)
- [ ] Motion detection alerts
- [ ] Cloud backup
- [ ] 2-way audio
- [ ] Share camera với người khác

## 📄 License

MIT License - Tự do sử dụng cho mục đích cá nhân và thương mại.

## 👨‍💻 Hỗ trợ

Nếu gặp vấn đề, vui lòng:
1. Kiểm tra phần Troubleshooting ở trên
2. Đảm bảo camera hỗ trợ RTSP hoặc HLS
3. Test URL trên VLC Media Player trước

---

**Lưu ý**: App này không chứa dữ liệu mock, tất cả stream đều là thật từ camera IP của bạn.
