# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2025-10-28

### Added
- ✨ Initial release
- 📹 RTSP/HLS video streaming support via VLC Player
- 🔍 Auto discovery camera qua mDNS và SSDP/UPnP
- 📱 Multi-view screen (2x2, 3x3, 4x4 grid)
- 🎨 Material 3 UI với dark/light theme
- 🔒 Secure storage cho credentials
- 📸 Snapshot feature
- 🔄 Auto reconnect khi mất kết nối
- 🖥️ Fullscreen mode
- 📤 Export/Import camera list
- ✅ Camera status indicator (online/offline)
- 🎯 Play/Pause/Reconnect controls
- 📝 Camera info dialog
- 🗑️ Delete camera với confirmation
- ✏️ Edit camera information
- 📋 Example URLs trong add camera form

### Features
- Multi-camera management
- Hardware acceleration video playback
- Responsive grid layout
- Camera card với thumbnail placeholder
- Status indicators
- Type badges (RTSP/HLS)
- Masked URL display for security
- Auto-rotate support
- Landscape fullscreen
- TCP RTSP streaming (stable)
- Network caching optimization

### Supported Platforms
- ✅ Android (API 21+)
- ✅ iOS (12.0+)

### Camera Brands Supported
- Hikvision
- Dahua
- Axis
- Foscam
- TP-Link
- Xiaomi/Yi
- Reolink
- Amcrest
- Generic ONVIF cameras

### Documentation
- README.md - User guide
- SETUP.md - Setup instructions
- BUILD.md - Build and deployment guide
- TECHNICAL.md - Technical documentation
- CAMERA_URLS.md - Camera URL formats
- CHANGELOG.md - This file

### Known Issues
- iOS Simulator không hỗ trợ HW acceleration
- mDNS/SSDP discovery phụ thuộc router config
- Multi-view > 9 cameras có thể lag trên thiết bị cũ

### Coming Soon
- [ ] Video recording
- [ ] Playback recorded videos
- [ ] Motion detection
- [ ] Push notifications
- [ ] PTZ controls
- [ ] 2-way audio
- [ ] Cloud backup
- [ ] Timeline view
- [ ] Snapshot gallery
- [ ] Face detection

## Future Versions

### [1.1.0] - Planned
- Video recording và playback
- Motion detection alerts
- Snapshot gallery
- Share camera với người khác
- Custom resolution selection

### [1.2.0] - Planned
- PTZ control support
- 2-way audio
- Timeline view
- Cloud backup integration

### [2.0.0] - Planned
- AI-powered features
- Face detection
- Object detection
- Smart alerts
- Multi-user support
- Web dashboard
