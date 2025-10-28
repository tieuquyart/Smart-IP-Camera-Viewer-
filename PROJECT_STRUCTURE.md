# 📁 Smart IP Camera Viewer - Project Structure

```
smart_ip_camera_viewer/
│
├── android/                          # Android native code
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml  # Permissions & configs
│   │   │   └── kotlin/              # MainActivity
│   │   └── build.gradle             # Android build config
│   └── settings.gradle
│
├── ios/                              # iOS native code
│   ├── Runner/
│   │   └── Info.plist               # iOS permissions & configs
│   └── Podfile                      # CocoaPods dependencies
│
├── lib/                              # Flutter app code
│   ├── main.dart                    # Entry point
│   │
│   ├── models/                      # Data models
│   │   └── camera_model.dart       # Camera information model
│   │
│   ├── services/                    # Business logic
│   │   ├── camera_service.dart     # Camera CRUD & state management
│   │   ├── discovery_service.dart  # Auto-discovery (mDNS/SSDP)
│   │   └── secure_storage.dart     # Encrypted storage
│   │
│   ├── screens/                     # UI screens
│   │   ├── home_screen.dart        # Main screen - camera list
│   │   ├── player_screen.dart      # Single camera viewer
│   │   └── multi_view_screen.dart  # Multi-camera grid view
│   │
│   └── widgets/                     # Reusable widgets
│       ├── camera_card.dart        # Camera card widget
│       └── connection_form.dart    # Add/Edit camera form
│
├── test/                            # Unit & widget tests
│   ├── camera_model_test.dart
│   └── widget_test.dart
│
├── .vscode/                         # VS Code settings
│   ├── extensions.json
│   └── settings.json
│
├── .gitignore                       # Git ignore rules
├── analysis_options.yaml            # Dart linter rules
├── pubspec.yaml                     # Dependencies
│
└── Documentation/
    ├── README.md                    # Main documentation
    ├── QUICKSTART.md                # Quick start guide (⭐ START HERE)
    ├── SETUP.md                     # Flutter installation
    ├── BUILD.md                     # Build & deployment
    ├── TECHNICAL.md                 # Technical details
    ├── CAMERA_URLS.md               # Camera URL formats
    ├── CHANGELOG.md                 # Version history
    └── LICENSE                      # MIT License
```

## 🎯 Key Files Explained

### Main Application
- **`lib/main.dart`** - App entry point, theme, routing
- **`lib/screens/home_screen.dart`** - Main UI with camera list
- **`lib/screens/player_screen.dart`** - Single camera player
- **`lib/screens/multi_view_screen.dart`** - Multi-camera grid

### Core Logic
- **`lib/services/camera_service.dart`** - Camera CRUD operations
- **`lib/services/discovery_service.dart`** - Network discovery
- **`lib/services/secure_storage.dart`** - Encrypted storage
- **`lib/models/camera_model.dart`** - Camera data model

### UI Components
- **`lib/widgets/camera_card.dart`** - Camera thumbnail card
- **`lib/widgets/connection_form.dart`** - Add/Edit form

### Configuration
- **`android/app/src/main/AndroidManifest.xml`** - Android permissions
- **`ios/Runner/Info.plist`** - iOS permissions
- **`pubspec.yaml`** - Dependencies & metadata

### Documentation
- **`QUICKSTART.md`** ⭐ - Start here!
- **`README.md`** - Full user guide
- **`CAMERA_URLS.md`** - URL examples for 10+ camera brands
- **`SETUP.md`** - Flutter installation guide
- **`BUILD.md`** - How to build APK/iOS
- **`TECHNICAL.md`** - Architecture & API docs

## 📦 Dependencies

### Core
- `flutter_vlc_player` - Video streaming (RTSP/HLS)
- `provider` - State management
- `flutter_secure_storage` - Encrypted storage

### Network
- `multicast_dns` - mDNS discovery
- `connectivity_plus` - Network status

### Utilities
- `uuid` - Generate unique IDs
- `shared_preferences` - Simple storage

## 🎨 Design Patterns

- **State Management**: Provider (ChangeNotifier)
- **Architecture**: Service Layer + Widgets
- **Storage**: Repository pattern with Secure Storage
- **Navigation**: Named routes + Navigator 2.0

## 🔑 Features Mapping

| Feature | File(s) |
|---------|---------|
| Camera list | `home_screen.dart` + `camera_card.dart` |
| Add camera | `connection_form.dart` + `camera_service.dart` |
| Play video | `player_screen.dart` + VLC Player |
| Multi-view | `multi_view_screen.dart` |
| Discovery | `discovery_service.dart` |
| Storage | `secure_storage.dart` |
| Export/Import | `camera_service.dart` |

## 🚀 Getting Started

1. **First time?** → Read [QUICKSTART.md](QUICKSTART.md)
2. **Need Flutter?** → Read [SETUP.md](SETUP.md)
3. **Finding camera URL?** → Read [CAMERA_URLS.md](CAMERA_URLS.md)
4. **Building APK?** → Read [BUILD.md](BUILD.md)
5. **Developer?** → Read [TECHNICAL.md](TECHNICAL.md)

## 📝 Development Workflow

```bash
# 1. Install dependencies
flutter pub get

# 2. Run app
flutter run

# 3. Run tests
flutter test

# 4. Build APK
flutter build apk --release

# 5. Check code quality
flutter analyze
```

## 🔧 Customization Points

Want to customize? Here's where:

- **Theme/Colors**: `lib/main.dart` → `ThemeData`
- **Add feature**: Create new service in `lib/services/`
- **New screen**: Add to `lib/screens/`
- **New widget**: Add to `lib/widgets/`
- **Camera logic**: Edit `lib/services/camera_service.dart`
- **Storage format**: Edit `lib/models/camera_model.dart`

## 🎯 File Naming Convention

- **Screens**: `*_screen.dart` (e.g., `home_screen.dart`)
- **Widgets**: `*_widget.dart` or descriptive name
- **Services**: `*_service.dart`
- **Models**: `*_model.dart`
- **Tests**: `*_test.dart`

## 📊 Code Statistics

- **Dart Files**: ~10 files
- **Lines of Code**: ~2,500+ LOC
- **Screens**: 3 main screens
- **Services**: 3 core services
- **Models**: 1 main model
- **Widgets**: 2 reusable widgets
- **Tests**: 2 test suites

## 🛠️ Technology Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.0+ |
| Language | Dart 2.17+ |
| Video | VLC (libVLC) |
| Storage | Secure Storage (AES) |
| State | Provider |
| Network | mDNS, SSDP |
| UI | Material 3 |

## 🎨 UI/UX Highlights

- ✅ Material 3 design
- ✅ Dark/Light theme
- ✅ Responsive layout
- ✅ Smooth animations
- ✅ Loading states
- ✅ Error handling
- ✅ Offline support

## 📱 Platform Support

| Platform | Status | Min Version |
|----------|--------|-------------|
| Android | ✅ Full | API 21 (5.0) |
| iOS | ✅ Full | iOS 12.0 |
| Web | ❌ Not supported | VLC limitation |
| Desktop | ⚠️ Possible | Not tested |

## 🔐 Security Features

- ✅ Encrypted credential storage
- ✅ No password logging
- ✅ Masked URL display
- ✅ Secure export (no passwords)
- ✅ HTTPS support
- ✅ Local network only option

## 📚 External Resources

- [Flutter Docs](https://flutter.dev)
- [VLC Player Plugin](https://pub.dev/packages/flutter_vlc_player)
- [RTSP Spec](https://tools.ietf.org/html/rfc2326)
- [ONVIF Standard](https://www.onvif.org)

---

**Ready to start?** → [QUICKSTART.md](QUICKSTART.md) ⭐
