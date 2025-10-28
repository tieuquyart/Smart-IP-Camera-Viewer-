# Smart IP Camera Viewer - Tài liệu Kỹ thuật

## Kiến trúc

### State Management
- **Provider**: Quản lý state toàn app
- **CameraService**: ChangeNotifier quản lý danh sách camera

### Storage
- **flutter_secure_storage**: Lưu trữ mã hóa cho credentials
- **shared_preferences**: Settings (nếu cần mở rộng)

### Video Streaming
- **flutter_vlc_player**: Player hỗ trợ RTSP, HLS, HTTP
- **Hardware acceleration**: Enabled by default

## Data Flow

```
User Action → Screen → Service → Storage
                ↓
            Provider notify
                ↓
            UI Update
```

## Models

### CameraModel
```dart
{
  id: String (UUID),
  name: String,
  url: String,
  username: String?,
  password: String?,
  type: 'rtsp' | 'hls',
  addedAt: DateTime,
  isOnline: bool
}
```

## Services

### CameraService
- `initialize()`: Load cameras từ storage
- `addCamera(camera)`: Thêm camera mới
- `updateCamera(camera)`: Cập nhật thông tin
- `removeCamera(id)`: Xóa camera
- `updateCameraStatus(id, isOnline)`: Cập nhật trạng thái
- `exportCameras()`: Export ra JSON
- `importCameras(json)`: Import từ JSON

### DiscoveryService
- `discoverViaMDNS()`: Tìm camera qua mDNS
- `discoverViaSSDP()`: Tìm camera qua SSDP/UPnP
- `discoverAll()`: Kết hợp cả hai phương thức

### SecureStorageService
- `saveCameras(list)`: Lưu danh sách (mã hóa)
- `loadCameras()`: Đọc danh sách
- `clearAll()`: Xóa tất cả
- `exportCameras(list)`: Export (không có password)
- `importCameras(json)`: Import

## Screens

### HomeScreen
- Hiển thị grid cameras
- Add/Edit/Delete camera
- Discovery
- Navigate to Player/MultiView

### PlayerScreen
- Single camera view
- Play/Pause/Reconnect
- Snapshot
- Fullscreen
- Camera info

### MultiViewScreen
- Grid view (2x2, 3x3, 4x4)
- Auto reconnect
- Tap to fullscreen
- Refresh all

## Widgets

### CameraCard
- Thumbnail placeholder
- Status indicator (online/offline)
- Type badge (RTSP/HLS)
- Name & URL
- Action buttons

### ConnectionForm
- Add/Edit camera
- Form validation
- Example URLs
- Test connection (placeholder)

## Network Discovery

### mDNS
- Service types: `_rtsp._tcp`, `_http._tcp`, `_onvif._tcp`
- Multicast DNS query
- Parse PTR, SRV, A records

### SSDP/UPnP
- M-SEARCH multicast message
- Parse LOCATION header
- Extract device info

## VLC Player Configuration

```dart
VlcPlayerController.network(
  url,
  hwAcc: HwAcc.full,          // Hardware acceleration
  autoPlay: true,             // Auto start
  options: VlcPlayerOptions(
    advanced: VlcAdvancedOptions([
      VlcAdvancedOptions.networkCaching(1000),
    ]),
    rtp: VlcRtpOptions([
      '--rtsp-tcp',            // Force TCP for RTSP
    ]),
  ),
)
```

## Security Considerations

1. **Password Storage**
   - Encrypted với flutter_secure_storage
   - Android: EncryptedSharedPreferences
   - iOS: Keychain

2. **Logging**
   - Không log credentials
   - Mask URL khi hiển thị
   - Remove password trong export

3. **Network**
   - RTSP có thể dùng authentication
   - Support cleartext traffic (cần cho local IP)

## Performance Optimization

1. **Multi-view**
   - Limit cameras theo grid size
   - Dispose unused controllers
   - Auto reconnect với debounce

2. **Memory**
   - Dispose controllers properly
   - Clear listeners
   - Limit cache size

3. **Network**
   - TCP cho RTSP (stable hơn UDP)
   - Network caching 1000ms
   - HW acceleration

## Extension Ideas

### Priority 1 (Quan trọng)
- [ ] Recording/Playback
- [ ] Motion detection
- [ ] Push notifications
- [ ] Snapshot gallery

### Priority 2 (Nâng cao)
- [ ] PTZ control
- [ ] 2-way audio
- [ ] Cloud backup
- [ ] Timeline view

### Priority 3 (Thêm)
- [ ] Face detection
- [ ] AI alerts
- [ ] Multi-user support
- [ ] Web dashboard

## Testing

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test
```

### Manual Testing Checklist
- [ ] Add camera (RTSP)
- [ ] Add camera (HLS)
- [ ] Play/Pause
- [ ] Fullscreen
- [ ] Multi-view
- [ ] Export/Import
- [ ] Discovery
- [ ] Dark/Light theme
- [ ] Rotation
- [ ] Low battery
- [ ] No network
- [ ] Background/Foreground

## Deployment

### Android
- minSdk: 21 (Android 5.0)
- targetSdk: 34 (Android 14)
- MultiDex enabled

### iOS
- iOS 12.0+
- bitcode disabled (VLC requirement)

## Dependencies Version

```yaml
flutter_vlc_player: ^7.3.1
flutter_secure_storage: ^9.2.2
provider: ^6.1.2
multicast_dns: ^0.3.2
connectivity_plus: ^6.0.3
uuid: ^4.3.3
```

## Known Issues

1. **VLC Player**
   - iOS simulator không hỗ trợ HW acceleration
   - Một số codec cần native build

2. **Discovery**
   - mDNS/SSDP phụ thuộc router config
   - Firewall có thể block multicast

3. **Performance**
   - Multi-view > 9 cameras có thể lag trên thiết bị cũ
   - 4K stream cần thiết bị mạnh

## Support

- Flutter version: 3.0+
- Dart version: 2.17+
- VLC: 3.x embedded

## References

- [VLC Android](https://github.com/videolan/vlc-android)
- [RTSP RFC 2326](https://tools.ietf.org/html/rfc2326)
- [HLS Apple Spec](https://developer.apple.com/streaming/)
- [mDNS RFC 6762](https://tools.ietf.org/html/rfc6762)
- [UPnP Spec](http://upnp.org/specs/arch/UPnP-arch-DeviceArchitecture-v2.0.pdf)
